import { Types } from 'mongoose';
import { logger } from '../../config/logger.js';
import { enqueueEmail } from '../../infra/queue/queues.js';
import { getSignedUrl } from '../../infra/storage/storage.js';
import { ServiceCategoryModel } from '../../models/catalog.model.js';
import { toPoint } from '../../models/shared.js';
import { TechnicianProfileModel, type TechnicianProfileDocument } from '../../models/technicianProfile.model.js';
import { UserModel, toPublicUser, type UserDocument } from '../../models/user.model.js';
import { badRequest, conflict, notFound } from '../../shared/errors.js';
import { toPage, searchRegex, type Page } from '../../shared/http.js';
import { toCents, toEuros } from '../../shared/utils/money.js';
import { Role, UserStatus, type AuthUser } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { assertUploadedKey } from '../uploads/uploads.service.js';
import type {
  CategoriesBody,
  ListTechniciansQuery,
  OperationsBody,
  ServiceBody,
  UpdateServiceBody,
  VerificationBody,
} from './technicians.schemas.js';

const MAX_SERVICES = 50;

export interface CategoryRef {
  id: string;
  name: string;
}

type IdLike = Types.ObjectId | string | null | undefined;

/** id → name for the given category ids (unknown ids are dropped). */
export async function categoryNames(ids: IdLike[]): Promise<Map<string, string>> {
  const unique = [...new Set(ids.filter(Boolean).map(String))];
  if (!unique.length) return new Map();
  const rows = await ServiceCategoryModel.find({ _id: { $in: unique } }).select('name').lean();
  return new Map(rows.map((row) => [String(row._id), row.name]));
}

export function categoryRefs(ids: IdLike[] | undefined, names: Map<string, string>): CategoryRef[] {
  return (ids ?? [])
    .map((id) => String(id))
    .filter((id) => names.has(id))
    .map((id) => ({ id, name: names.get(id)! }));
}

export const fromPoint = (point?: { coordinates?: number[] } | null) => {
  const [longitude, latitude] = point?.coordinates ?? [];
  return longitude === undefined || latitude === undefined ? null : { latitude, longitude };
};

export function presentServices(profile: TechnicianProfileDocument) {
  return profile.services.map((service) => ({
    id: String(service._id),
    name: service.name,
    categoryId: service.categoryId ? String(service.categoryId) : undefined,
    price: toEuros(service.priceCents),
    level: service.level ?? 'regular',
  }));
}

/** Technician profile as the app expects it (`profile` in GET /technicians/me). */
export function presentProfile(
  profile: TechnicianProfileDocument,
  user: UserDocument,
  names: Map<string, string>,
  options: { withDocumentUrl?: boolean } = {},
) {
  const cbe = profile.cbeDocument;
  return {
    vatNumber: profile.vatNumber ?? undefined,
    cbeDocument: cbe?.key
      ? {
          key: cbe.key,
          name: cbe.name,
          uploadedAt: cbe.uploadedAt,
          ...(options.withDocumentUrl ? { url: getSignedUrl(cbe.key, 300) } : {}),
        }
      : null,
    verificationStatus: user.status,
    rejectionReason: user.status === UserStatus.Rejected ? (profile.rejectionReason ?? undefined) : undefined,
    categories: categoryRefs(profile.categories, names),
    services: presentServices(profile),
    openHour: profile.openHour,
    closeHour: profile.closeHour,
    dispatchZoneKm: profile.dispatchZoneKm,
    routeOpportunitiesEnabled: profile.routeOpportunitiesEnabled,
    location: fromPoint(profile.location),
    payoutsEnabled: profile.payoutsEnabled,
    rating: { average: profile.rating?.average ?? 0, count: profile.rating?.count ?? 0 },
    completedJobs: profile.completedJobs ?? 0,
  };
}

/** Admin row: public user + profile fields; `id` is the user id. */
async function presentForAdmin(user: UserDocument, profile: TechnicianProfileDocument | null) {
  const base = toPublicUser(user);
  if (!profile) return { ...base, profile: null };
  const names = await categoryNames([...profile.categories, ...profile.services.map((service) => service.categoryId)]);
  const presented = presentProfile(profile, user, names, { withDocumentUrl: true });
  return {
    ...presented,
    ...base,
    rating: presented.rating,
    rejectionReason: profile.rejectionReason ?? undefined,
    reviewedAt: profile.reviewedAt ?? undefined,
    submittedAt: profile.createdAt,
  };
}

async function ensureProfile(userId: string): Promise<TechnicianProfileDocument> {
  const existing = await TechnicianProfileModel.findOne({ userId });
  if (existing) return existing;
  try {
    return await TechnicianProfileModel.create({ userId });
  } catch {
    const again = await TechnicianProfileModel.findOne({ userId });
    if (!again) throw notFound('Technician profile not found');
    return again;
  }
}

async function loadTechnician(userId: string): Promise<UserDocument> {
  const user = await UserModel.findOne({ _id: userId, role: Role.Technician, deletedAt: null });
  if (!user) throw notFound('Technician not found');
  return user;
}

async function sendEmail(job: Parameters<typeof enqueueEmail>[0]): Promise<void> {
  try {
    await enqueueEmail(job);
  } catch (error) {
    logger.warn({ err: error, template: job.template }, 'Could not queue email');
  }
}

// ---------------------------------------------------------------- admin

async function pageOfTechnicians(filter: Record<string, unknown>, page: number, limit: number, search?: string) {
  const regex = searchRegex(search);
  const where: Record<string, unknown> = { role: Role.Technician, deletedAt: null, ...filter };
  if (regex) where.$or = [{ name: regex }, { email: regex }, { phone: regex }];
  const [users, total] = await Promise.all([
    UserModel.find(where)
      .sort({ createdAt: -1 })
      .skip((page - 1) * limit)
      .limit(limit),
    UserModel.countDocuments(where),
  ]);
  const profiles = await TechnicianProfileModel.find({ userId: { $in: users.map((user) => user._id) } });
  const byUser = new Map(profiles.map((profile) => [String(profile.userId), profile]));
  const items = await Promise.all(users.map((user) => presentForAdmin(user, byUser.get(user.id as string) ?? null)));
  return toPage(items, page, limit, total);
}

export function listApplications(input: { page: number; limit: number; search?: string }) {
  return pageOfTechnicians({ status: UserStatus.Pending }, input.page, input.limit, input.search);
}

export function listTechnicians(input: ListTechniciansQuery) {
  return pageOfTechnicians(input.status ? { status: input.status } : {}, input.page, input.limit, input.search);
}

export async function getTechnician(userId: string) {
  const user = await loadTechnician(userId);
  return presentForAdmin(user, await TechnicianProfileModel.findOne({ userId }));
}

export async function approveApplication(admin: AuthUser, userId: string) {
  const user = await loadTechnician(userId);
  if (user.status !== UserStatus.Pending && user.status !== UserStatus.Rejected) {
    throw conflict(`Technician is already ${user.status}`);
  }
  const profile = await ensureProfile(userId);
  user.status = UserStatus.Active;
  await user.save();
  profile.set('rejectionReason', undefined);
  profile.reviewedAt = new Date();
  profile.set('reviewedBy', admin.id);
  await profile.save();
  await sendEmail({ to: user.email, template: 'technician_approved', data: { name: user.name } });
  await notifyUsers([userId], {
    type: 'technician_approved',
    title: 'Account approved',
    body: 'Your documents were verified. You can now receive jobs.',
  });
  return presentForAdmin(user, profile);
}

export async function rejectApplication(admin: AuthUser, userId: string, reason: string) {
  const user = await loadTechnician(userId);
  if (user.status !== UserStatus.Pending) throw conflict(`Technician is already ${user.status}`);
  const profile = await ensureProfile(userId);
  user.status = UserStatus.Rejected;
  await user.save();
  profile.rejectionReason = reason;
  profile.reviewedAt = new Date();
  profile.set('reviewedBy', admin.id);
  await profile.save();
  await sendEmail({ to: user.email, template: 'technician_rejected', data: { name: user.name, reason } });
  await notifyUsers([userId], { type: 'technician_rejected', title: 'Application not approved', body: reason });
  return presentForAdmin(user, profile);
}

// ---------------------------------------------------------------- technician self-service

export async function getMe(userId: string) {
  const user = await loadTechnician(userId);
  const profile = await ensureProfile(userId);
  const names = await categoryNames([...profile.categories, ...profile.services.map((service) => service.categoryId)]);
  return { user: toPublicUser(user), profile: presentProfile(profile, user, names) };
}

async function assertCategories(ids: string[]): Promise<void> {
  if (!ids.length) return;
  const count = await ServiceCategoryModel.countDocuments({ _id: { $in: ids } });
  if (count !== ids.length) throw badRequest('Unknown service category', [{ field: 'categoryIds', message: 'Unknown service category' }]);
}

export async function updateOperations(userId: string, input: OperationsBody) {
  await loadTechnician(userId);
  const profile = await ensureProfile(userId);
  if (input.openHour !== undefined) profile.openHour = input.openHour;
  if (input.closeHour !== undefined) profile.closeHour = input.closeHour;
  if (input.dispatchZoneKm !== undefined) profile.dispatchZoneKm = input.dispatchZoneKm;
  if (input.routeOpportunitiesEnabled !== undefined) profile.routeOpportunitiesEnabled = input.routeOpportunitiesEnabled;
  if (input.latitude !== undefined && input.longitude !== undefined) {
    profile.set('location', toPoint(input.latitude, input.longitude));
    // Keep the user's own location in sync (used as the default search origin).
    await UserModel.updateOne({ _id: userId }, { $set: { location: toPoint(input.latitude, input.longitude) } });
  }
  await profile.save();
  return getMe(userId);
}

export async function setCategories(userId: string, input: CategoriesBody) {
  await loadTechnician(userId);
  const ids = [...new Set(input.categoryIds)];
  await assertCategories(ids);
  const profile = await ensureProfile(userId);
  profile.set('categories', ids);
  await profile.save();
  return getMe(userId);
}

export async function addService(userId: string, input: ServiceBody) {
  await loadTechnician(userId);
  if (input.categoryId) await assertCategories([input.categoryId]);
  const profile = await ensureProfile(userId);
  if (profile.services.length >= MAX_SERVICES) throw badRequest(`At most ${MAX_SERVICES} services`);
  profile.services.push({
    name: input.name,
    priceCents: toCents(input.price),
    level: input.level,
    ...(input.categoryId ? { categoryId: new Types.ObjectId(input.categoryId) } : {}),
  });
  await profile.save();
  return getMe(userId);
}

export async function updateService(userId: string, serviceId: string, input: UpdateServiceBody) {
  await loadTechnician(userId);
  const profile = await ensureProfile(userId);
  const service = profile.services.id(serviceId);
  if (!service) throw notFound('Service not found');
  if (input.categoryId) await assertCategories([input.categoryId]);
  if (input.name !== undefined) service.name = input.name;
  if (input.price !== undefined) service.priceCents = toCents(input.price);
  if (input.level !== undefined) service.level = input.level;
  if (input.categoryId !== undefined) service.set('categoryId', input.categoryId ?? undefined);
  await profile.save();
  return getMe(userId);
}

export async function removeService(userId: string, serviceId: string) {
  await loadTechnician(userId);
  const profile = await ensureProfile(userId);
  const service = profile.services.id(serviceId);
  if (!service) throw notFound('Service not found');
  service.deleteOne();
  await profile.save();
  return getMe(userId);
}

export async function updateVerification(authUser: AuthUser, input: VerificationBody) {
  const user = await loadTechnician(authUser.id);
  const profile = await ensureProfile(authUser.id);
  if (input.vatNumber !== undefined) profile.vatNumber = input.vatNumber;
  if (input.cbeDocumentKey) {
    const parsed = await assertUploadedKey(authUser, input.cbeDocumentKey, ['cbe_document']);
    profile.set('cbeDocument', { key: parsed.key, name: input.cbeDocumentName ?? 'CBE document', uploadedAt: new Date() });
  }
  // A rejected technician who sends new details goes back to the approval queue.
  if (user.status === UserStatus.Rejected && (input.vatNumber !== undefined || input.cbeDocumentKey)) {
    user.status = UserStatus.Pending;
    await user.save();
    profile.set('rejectionReason', undefined);
  }
  await profile.save();
  return getMe(authUser.id);
}

export type TechnicianAdminPage = Page<Awaited<ReturnType<typeof presentForAdmin>>>;
