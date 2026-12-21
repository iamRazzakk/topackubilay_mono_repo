import { randomInt } from 'node:crypto';
import bcrypt from 'bcryptjs';
import { logger } from '../../config/logger.js';
import { enqueueEmail } from '../../infra/queue/queues.js';
import { CompanyModel } from '../../models/company.model.js';
import { UserModel, toPublicUser, type UserDocument } from '../../models/user.model.js';
import { conflict, notFound } from '../../shared/errors.js';
import { paginate, searchRegex, type Page } from '../../shared/http.js';
import { Role, UserStatus } from '../auth/auth.types.js';
import { revokeAllSessions } from '../auth/session.service.js';
import type { CreateEmployeeBody, ListEmployeesQuery, UpdateEmployeeBody } from './employees.schemas.js';

type PublicUser = ReturnType<typeof toPublicUser>;

const LOWER = 'abcdefghijkmnpqrstuvwxyz';
const UPPER = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
const DIGITS = '23456789';
const SYMBOLS = '!@#$%*?';

/** 12-character temporary password with at least one lower, upper, digit and symbol. */
export function temporaryPassword(length = 12): string {
  const pick = (set: string) => set[randomInt(set.length)]!;
  const all = LOWER + UPPER + DIGITS + SYMBOLS;
  const chars = [pick(LOWER), pick(UPPER), pick(DIGITS), pick(SYMBOLS)];
  while (chars.length < length) chars.push(pick(all));
  for (let index = chars.length - 1; index > 0; index -= 1) {
    const swap = randomInt(index + 1);
    [chars[index], chars[swap]] = [chars[swap]!, chars[index]!];
  }
  return chars.join('');
}

const scope = (companyId: string) => ({ companyId, role: Role.Employee, deletedAt: null });

async function loadEmployee(companyId: string, employeeId: string): Promise<UserDocument> {
  const employee = await UserModel.findOne({ _id: employeeId, ...scope(companyId) });
  if (!employee) throw notFound('Employee not found');
  return employee;
}

const isDuplicateKey = (error: unknown) => (error as { code?: number }).code === 11000;

export async function listEmployees(companyId: string, input: ListEmployeesQuery): Promise<Page<PublicUser>> {
  const filter: Record<string, unknown> = scope(companyId);
  if (input.status) filter.status = input.status;
  const search = searchRegex(input.search);
  if (search) filter.$or = [{ name: search }, { email: search }, { phone: search }, { skill: search }];
  return paginate<UserDocument, PublicUser>(UserModel, filter, { page: input.page, limit: input.limit }, toPublicUser);
}

/** Lightweight list for job assignment pickers. */
export async function employeeOptions(companyId: string): Promise<Array<{ id: string; name: string; skill?: string }>> {
  const employees = await UserModel.find({ ...scope(companyId), status: UserStatus.Active }).select('name skill').sort({ name: 1 }).lean();
  return employees.map((employee) => ({ id: String(employee._id), name: employee.name, skill: employee.skill ?? undefined }));
}

export async function createEmployee(companyId: string, input: CreateEmployeeBody): Promise<PublicUser> {
  if (await UserModel.exists({ email: input.email })) throw conflict('An account with this email already exists');
  const company = await CompanyModel.findById(companyId).select('name').lean();
  if (!company) throw notFound('Company not found');
  const password = temporaryPassword();
  let employee: UserDocument;
  try {
    employee = await UserModel.create({
      name: input.name,
      email: input.email,
      phone: input.phone || undefined,
      skill: input.skill ?? '',
      note: input.note ?? '',
      passwordHash: await bcrypt.hash(password, 12),
      role: Role.Employee,
      status: UserStatus.Active,
      companyId,
      mustChangePassword: true,
    });
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('An account with this email already exists');
    throw error;
  }
  try {
    await enqueueEmail({
      to: employee.email,
      template: 'credentials',
      data: { name: employee.name, email: employee.email, password, companyName: company.name },
    });
  } catch (error) {
    logger.error({ err: error, employeeId: employee.id }, 'Could not queue employee credentials email');
  }
  return toPublicUser(employee);
}

export async function updateEmployee(companyId: string, employeeId: string, input: UpdateEmployeeBody): Promise<PublicUser> {
  const employee = await loadEmployee(companyId, employeeId);
  if (input.email && input.email !== employee.email) {
    if (await UserModel.exists({ email: input.email, _id: { $ne: employee._id } })) {
      throw conflict('An account with this email already exists');
    }
    employee.email = input.email;
  }
  if (input.name !== undefined) employee.name = input.name;
  if (input.phone !== undefined) employee.set('phone', input.phone || undefined);
  if (input.skill !== undefined) employee.skill = input.skill;
  if (input.note !== undefined) employee.note = input.note;
  try {
    await employee.save();
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('An account with this email already exists');
    throw error;
  }
  return toPublicUser(employee);
}

export async function setEmployeeStatus(companyId: string, employeeId: string, status: 'active' | 'blocked'): Promise<PublicUser> {
  const employee = await loadEmployee(companyId, employeeId);
  employee.status = status;
  await employee.save();
  if (status === UserStatus.Blocked) await revokeAllSessions(employee.id as string);
  return toPublicUser(employee);
}

export async function deleteEmployee(companyId: string, employeeId: string): Promise<void> {
  const employee = await loadEmployee(companyId, employeeId);
  employee.status = UserStatus.Blocked;
  employee.deletedAt = new Date();
  await employee.save();
  await revokeAllSessions(employee.id as string);
}
