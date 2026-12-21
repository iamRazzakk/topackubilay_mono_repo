import { randomBytes } from 'node:crypto';
import bcrypt from 'bcryptjs';
import { env } from '../../config/env.js';
import { enqueueEmail } from '../../infra/queue/queues.js';
import { CompanyModel, type CompanyDocument } from '../../models/company.model.js';
import { UserModel } from '../../models/user.model.js';
import { conflict, notFound } from '../../shared/errors.js';
import { paginate, searchRegex } from '../../shared/http.js';
import { inTransaction } from '../../shared/utils/transaction.js';
import { Role, UserStatus } from '../auth/auth.types.js';
import { revokeAllSessions } from '../auth/session.service.js';
import { notifyUsers } from '../notifications/notify.js';
import { toAdminCompany } from './company.presenter.js';
import type { CreateCompanyBody, ListCompaniesQuery, UpdateCompanyBody } from './companies.schemas.js';

const isDuplicateKey = (error: unknown) => (error as { code?: number })?.code === 11000;

/** Readable temporary password (letters + digits + symbol), emailed once. */
function temporaryPassword(): string {
  return `${randomBytes(9).toString('base64url')}a1!`;
}

export async function findCompany(id: string): Promise<CompanyDocument> {
  const company = await CompanyModel.findOne({ _id: id, deletedAt: null });
  if (!company) throw notFound('Company not found');
  return company;
}

export async function companyAdminIds(companyId: string): Promise<string[]> {
  const admins = await UserModel.find({ companyId, role: Role.CompanyAdmin, deletedAt: null }).select('_id').lean();
  return admins.map((admin) => String(admin._id));
}

async function revokeCompanySessions(companyId: string): Promise<void> {
  const users = await UserModel.find({ companyId }).select('_id').lean();
  await Promise.all(users.map((user) => revokeAllSessions(String(user._id))));
}

export async function listCompanies(query: ListCompaniesQuery) {
  const filter: Record<string, unknown> = { deletedAt: null };
  if (query.status) filter.status = query.status;
  if (query.verificationStatus) filter['verification.status'] = query.verificationStatus;
  const regex = searchRegex(query.search);
  if (regex) filter.$or = [{ name: regex }, { email: regex }, { phone: regex }];
  return paginate(CompanyModel, filter, { page: query.page, limit: query.limit }, (company: CompanyDocument) =>
    toAdminCompany(company),
  );
}

/** Creates the company and its company_admin login, then emails the temporary password. */
export async function createCompany(input: CreateCompanyBody) {
  const email = input.email.toLowerCase();
  const [companyTaken, userTaken] = await Promise.all([CompanyModel.exists({ email }), UserModel.exists({ email })]);
  if (companyTaken || userTaken) throw conflict('An account with this email already exists');

  const password = temporaryPassword();
  const passwordHash = await bcrypt.hash(password, 12);

  let company: CompanyDocument;
  try {
    company = await inTransaction(async (session) => {
      const [created] = await CompanyModel.create([{ name: input.name, email, phone: input.phone, note: input.note }], { session });
      if (!created) throw new Error('Company not created');
      const [admin] = await UserModel.create(
        [
          {
            name: input.name,
            email,
            phone: input.phone,
            passwordHash,
            role: Role.CompanyAdmin,
            status: UserStatus.Active,
            companyId: created._id,
            mustChangePassword: true,
          },
        ],
        { session },
      );
      if (!admin) throw new Error('Company admin not created');
      created.adminUserId = admin._id;
      await created.save({ session });
      return created;
    });
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('An account with this email already exists');
    throw error;
  }

  await enqueueEmail({
    to: email,
    template: 'credentials',
    data: { name: input.name, email, password, companyName: input.name, loginUrl: env.DASHBOARD_URL },
  });
  return toAdminCompany(company);
}

export async function getCompany(id: string) {
  return toAdminCompany(await findCompany(id));
}

export async function updateCompany(id: string, input: UpdateCompanyBody) {
  const company = await findCompany(id);
  if (input.email && input.email !== company.email) {
    const taken = await CompanyModel.exists({ email: input.email, _id: { $ne: company._id } });
    if (taken) throw conflict('A company with this email already exists');
    company.email = input.email;
  }
  if (input.name !== undefined) company.name = input.name;
  if (input.phone !== undefined) company.phone = input.phone;
  if (input.note !== undefined) company.note = input.note;
  try {
    await company.save();
  } catch (error) {
    if (isDuplicateKey(error)) throw conflict('A company with this email already exists');
    throw error;
  }
  return toAdminCompany(company);
}

export async function setCompanyStatus(id: string, status: CompanyDocument['status']) {
  const company = await findCompany(id);
  company.status = status;
  await company.save();
  if (status === 'inactive') await revokeCompanySessions(company.id as string);
  return toAdminCompany(company);
}

/** Soft delete: the company disappears from lists, its users are blocked and signed out. */
export async function deleteCompany(id: string): Promise<void> {
  const company = await findCompany(id);
  company.deletedAt = new Date();
  company.status = 'inactive';
  await company.save();
  await UserModel.updateMany({ companyId: company._id, deletedAt: null }, { $set: { status: UserStatus.Blocked } });
  await revokeCompanySessions(company.id as string);
}

export async function approveVerification(id: string, adminId: string) {
  const company = await findCompany(id);
  if (company.verification?.status !== 'pending') throw conflict('There is no pending verification for this company');
  company.set({
    'verification.status': 'approved',
    'verification.rejectionReason': undefined,
    'verification.reviewedAt': new Date(),
    'verification.reviewedBy': adminId,
    status: 'active',
  });
  await company.save();

  await enqueueEmail({
    to: company.email,
    template: 'company_verification_approved',
    data: { name: company.name, companyName: company.name },
  });
  await notifyUsers(await companyAdminIds(company.id as string), {
    type: 'company_verification_approved',
    title: 'Company verified',
    body: `${company.name} has been verified. You can now receive work on Belwork.`,
    data: { companyId: company.id as string },
  });
  return toAdminCompany(company);
}

export async function rejectVerification(id: string, adminId: string, reason: string) {
  const company = await findCompany(id);
  if (company.verification?.status !== 'pending') throw conflict('There is no pending verification for this company');
  company.set({
    'verification.status': 'rejected',
    'verification.rejectionReason': reason,
    'verification.reviewedAt': new Date(),
    'verification.reviewedBy': adminId,
  });
  await company.save();

  await enqueueEmail({
    to: company.email,
    template: 'company_verification_rejected',
    data: { name: company.name, companyName: company.name, reason },
  });
  await notifyUsers(await companyAdminIds(company.id as string), {
    type: 'company_verification_rejected',
    title: 'Verification rejected',
    body: `Your company verification was rejected: ${reason}`,
    data: { companyId: company.id as string },
  });
  return toAdminCompany(company);
}
