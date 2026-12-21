import { logger } from '../../config/logger.js';
import { deleteObject } from '../../infra/storage/storage.js';
import { toPoint } from '../../models/shared.js';
import { UserModel, toPublicUser, type UserDocument } from '../../models/user.model.js';
import { badRequest, forbidden, notFound } from '../../shared/errors.js';
import { paginate, searchRegex, type Page } from '../../shared/http.js';
import { Role, UserStatus, type AuthUser } from '../auth/auth.types.js';
import { revokeAllSessions } from '../auth/session.service.js';
import { assertUploadedKey } from '../uploads/uploads.service.js';
import type { ListUsersQuery, UpdateProfileBody } from './users.schemas.js';

export type PublicUser = ReturnType<typeof toPublicUser>;

async function loadActiveUser(userId: string): Promise<UserDocument> {
  const user = await UserModel.findOne({ _id: userId, deletedAt: null });
  if (!user) throw notFound('User not found');
  return user;
}

// ---------------------------------------------------------------- own profile

export async function getProfile(authUser: AuthUser): Promise<PublicUser> {
  return toPublicUser(await loadActiveUser(authUser.id));
}

export async function updateProfile(authUser: AuthUser, input: UpdateProfileBody): Promise<PublicUser> {
  const user = await loadActiveUser(authUser.id);
  const { avatarKey, latitude, longitude, ...fields } = input;

  for (const [field, value] of Object.entries(fields)) {
    if (value === undefined) continue;
    // Empty strings clear optional text fields.
    if (value === '' && ['phone', 'bio', 'address'].includes(field)) user.set(field, undefined);
    else user.set(field, value);
  }

  if (avatarKey !== undefined) {
    const previous = user.avatarKey;
    if (avatarKey === null || avatarKey === '') {
      user.set('avatarKey', undefined);
    } else {
      const parsed = await assertUploadedKey(authUser, avatarKey, ['avatar']);
      if (parsed.ownerId !== authUser.id) throw forbidden('This file does not belong to you');
      user.avatarKey = parsed.key;
    }
    if (previous && previous !== user.avatarKey) {
      deleteObject(previous, 'public').catch((error: unknown) => logger.warn({ err: error }, 'Old avatar not deleted'));
    }
  }

  if (latitude !== undefined && longitude !== undefined) user.set('location', toPoint(latitude, longitude));

  await user.save();
  return toPublicUser(user);
}

/** GDPR delete: anonymise PII, keep the row (financial records reference it), sign out everywhere. */
export async function anonymiseUser(userId: string): Promise<void> {
  const user = await UserModel.findOne({ _id: userId, deletedAt: null }).select('+passwordHash');
  if (!user) throw notFound('User not found');
  const avatarKey = user.avatarKey;
  user.name = 'Deleted user';
  user.email = `deleted+${user.id as string}@deleted.belwork.invalid`;
  for (const field of ['phone', 'avatarKey', 'bio', 'address', 'location', 'passwordHash', 'authProviders', 'skill', 'note']) {
    user.set(field, undefined);
  }
  user.biometricEnabled = false;
  user.status = UserStatus.Blocked;
  user.deletedAt = new Date();
  await user.save();
  await revokeAllSessions(user.id as string);
  if (avatarKey) deleteObject(avatarKey, 'public').catch(() => undefined);
}

export async function deleteOwnAccount(authUser: AuthUser): Promise<void> {
  if (authUser.role === Role.Admin) throw badRequest('Admin accounts cannot be deleted from the profile');
  await anonymiseUser(authUser.id);
}

// ---------------------------------------------------------------- admin

export async function listUsers(input: ListUsersQuery): Promise<Page<PublicUser>> {
  const filter: Record<string, unknown> = { role: input.role ?? Role.Customer, deletedAt: null };
  if (input.status) filter.status = input.status;
  const search = searchRegex(input.search);
  if (search) filter.$or = [{ name: search }, { email: search }, { phone: search }];
  return paginate<UserDocument, PublicUser>(UserModel, filter, { page: input.page, limit: input.limit }, toPublicUser);
}

export async function getUser(userId: string): Promise<PublicUser> {
  return toPublicUser(await loadActiveUser(userId));
}

export async function setUserStatus(admin: AuthUser, userId: string, status: 'active' | 'blocked'): Promise<PublicUser> {
  if (admin.id === userId) throw badRequest('You cannot change your own status');
  const user = await loadActiveUser(userId);
  if (user.role === Role.Admin) throw forbidden('Admin accounts cannot be blocked');
  user.status = status;
  await user.save();
  if (status === UserStatus.Blocked) await revokeAllSessions(user.id as string);
  return toPublicUser(user);
}

export async function softDeleteUser(admin: AuthUser, userId: string): Promise<void> {
  if (admin.id === userId) throw badRequest('You cannot delete your own account');
  const user = await loadActiveUser(userId);
  if (user.role === Role.Admin) throw forbidden('Admin accounts cannot be deleted');
  user.status = UserStatus.Blocked;
  user.deletedAt = new Date();
  await user.save();
  await revokeAllSessions(user.id as string);
}
