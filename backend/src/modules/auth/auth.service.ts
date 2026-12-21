import { randomInt } from 'node:crypto';
import bcrypt from 'bcryptjs';
import { OAuth2Client } from 'google-auth-library';
import { createRemoteJWKSet, jwtVerify } from 'jose';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import { redis } from '../../infra/cache/redis.js';
import { enqueueEmail } from '../../infra/queue/queues.js';
import { CompanyModel } from '../../models/company.model.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel, toPublicUser, type UserDocument } from '../../models/user.model.js';
import { badRequest, conflict, forbidden, unauthorized } from '../../shared/errors.js';
import { Role, UserStatus, type AuthUser } from './auth.types.js';
import type { ChangePasswordBody, LoginBody, RegisterBody, ResetPasswordBody } from './auth.schemas.js';
import { createSession, revokeAllSessions, revokeSession, rotateRefreshToken, type SessionSubject } from './session.service.js';

export const BCRYPT_COST = 12;

export const hashPassword = (password: string) => bcrypt.hash(password, BCRYPT_COST);

export interface AuthSession {
  token: string;
  refreshToken: string;
  user: ReturnType<typeof toPublicUser>;
}

const subjectOf = (user: UserDocument): SessionSubject => ({
  id: user.id as string,
  role: user.role as Role,
  companyId: user.companyId?.toString() ?? null,
});

async function issueSession(user: UserDocument): Promise<AuthSession> {
  const pair = await createSession(subjectOf(user));
  return { ...pair, user: toPublicUser(user) };
}

async function sendEmail(job: Parameters<typeof enqueueEmail>[0]): Promise<void> {
  try {
    await enqueueEmail(job);
  } catch (error) {
    logger.warn({ err: error, template: job.template }, 'Could not queue email');
  }
}

/** Blocks sign-in for blocked accounts and for company staff of an inactive / deleted company. */
async function assertCanSignIn(user: UserDocument): Promise<void> {
  if (user.status === UserStatus.Blocked) throw forbidden('Your account has been blocked. Contact support.');
  if (user.role === Role.CompanyAdmin || user.role === Role.Employee) {
    const company = user.companyId ? await CompanyModel.findById(user.companyId).select('status deletedAt').lean() : null;
    if (!company || company.deletedAt || company.status === 'inactive') {
      throw forbidden('Your company account is not active. Contact support.');
    }
  }
}

export async function register(input: RegisterBody): Promise<AuthSession> {
  if (await UserModel.exists({ email: input.email })) throw conflict('An account with this email already exists');
  const isTechnician = input.role === Role.Technician;
  let user: UserDocument;
  try {
    user = await UserModel.create({
      name: input.name,
      email: input.email,
      phone: input.phone,
      language: input.language ?? 'en',
      passwordHash: await hashPassword(input.password),
      role: isTechnician ? Role.Technician : Role.Customer,
      status: isTechnician ? UserStatus.Pending : UserStatus.Active,
      lastLoginAt: new Date(),
    });
  } catch (error) {
    if ((error as { code?: number }).code === 11000) throw conflict('An account with this email already exists');
    throw error;
  }
  if (isTechnician) {
    await TechnicianProfileModel.create({ userId: user._id, vatNumber: input.vatNumber });
  } else {
    await sendEmail({ to: user.email, template: 'welcome', data: { name: user.name } });
  }
  return issueSession(user);
}

export async function login(input: LoginBody): Promise<AuthSession> {
  const user = await UserModel.findOne({ email: input.email, deletedAt: null }).select('+passwordHash');
  if (!user?.passwordHash || !(await bcrypt.compare(input.password, user.passwordHash))) {
    throw unauthorized('Invalid email or password');
  }
  await assertCanSignIn(user);
  user.lastLoginAt = new Date();
  await user.save();
  return issueSession(user);
}

// ---------------------------------------------------------------- social sign-in

interface SocialIdentity {
  provider: 'google' | 'apple';
  subject: string;
  email?: string;
  emailVerified: boolean;
  name?: string;
}

let googleClient: OAuth2Client | undefined;
const appleKeys = createRemoteJWKSet(new URL('https://appleid.apple.com/auth/keys'));

async function verifyGoogle(idToken: string): Promise<SocialIdentity> {
  if (!env.GOOGLE_CLIENT_IDS.length) throw badRequest('Google sign-in is not configured');
  googleClient ??= new OAuth2Client();
  let payload;
  try {
    const ticket = await googleClient.verifyIdToken({ idToken, audience: env.GOOGLE_CLIENT_IDS });
    payload = ticket.getPayload();
  } catch {
    throw unauthorized('Invalid Google token');
  }
  if (!payload?.sub) throw unauthorized('Invalid Google token');
  return {
    provider: 'google',
    subject: payload.sub,
    email: payload.email?.toLowerCase(),
    emailVerified: payload.email_verified === true,
    name: payload.name,
  };
}

async function verifyApple(idToken: string, name?: string): Promise<SocialIdentity> {
  if (!env.APPLE_CLIENT_IDS.length) throw badRequest('Apple sign-in is not configured');
  let payload;
  try {
    ({ payload } = await jwtVerify(idToken, appleKeys, { issuer: 'https://appleid.apple.com', audience: env.APPLE_CLIENT_IDS }));
  } catch {
    throw unauthorized('Invalid Apple token');
  }
  if (!payload.sub) throw unauthorized('Invalid Apple token');
  const email = typeof payload.email === 'string' ? payload.email.toLowerCase() : undefined;
  const verified = payload.email_verified === true || payload.email_verified === 'true';
  return { provider: 'apple', subject: payload.sub, email, emailVerified: verified, name };
}

async function socialSignIn(identity: SocialIdentity): Promise<AuthSession> {
  const providerField = `authProviders.${identity.provider}`;
  let user = await UserModel.findOne({ [providerField]: identity.subject, deletedAt: null });

  if (!user && identity.email && identity.emailVerified) {
    user = await UserModel.findOne({ email: identity.email, deletedAt: null });
    if (user) {
      user.set(providerField, identity.subject);
      await user.save();
    }
  }

  if (!user) {
    if (!identity.email) throw badRequest('Your account did not share an email address');
    if (!identity.emailVerified) throw badRequest('Your email address is not verified with the provider');
    if (await UserModel.exists({ email: identity.email })) throw conflict('An account with this email already exists');
    user = await UserModel.create({
      name: identity.name?.trim() || identity.email.split('@')[0] || 'Belwork user',
      email: identity.email,
      role: Role.Customer,
      status: UserStatus.Active,
      authProviders: { [identity.provider]: identity.subject },
    });
    await sendEmail({ to: user.email, template: 'welcome', data: { name: user.name } });
  }

  await assertCanSignIn(user);
  user.lastLoginAt = new Date();
  await user.save();
  return issueSession(user);
}

export async function googleSignIn(idToken: string): Promise<AuthSession> {
  return socialSignIn(await verifyGoogle(idToken));
}

export async function appleSignIn(idToken: string, name?: string): Promise<AuthSession> {
  return socialSignIn(await verifyApple(idToken, name));
}

// ---------------------------------------------------------------- tokens

export async function refresh(refreshToken: string): Promise<AuthSession> {
  let loaded: UserDocument | null = null;
  const pair = await rotateRefreshToken(refreshToken, async (userId) => {
    const user = await UserModel.findOne({ _id: userId, deletedAt: null });
    if (!user) return null;
    try {
      await assertCanSignIn(user);
    } catch {
      return null;
    }
    loaded = user;
    return subjectOf(user);
  });
  const user = loaded as UserDocument | null;
  if (!pair || !user) throw unauthorized('Session expired, please sign in again');
  return { ...pair, user: toPublicUser(user) };
}

export async function logout(user: AuthUser): Promise<void> {
  if (user.sessionId) await revokeSession(user.sessionId, user.id);
}

// ---------------------------------------------------------------- password reset (OTP)

const OTP_TTL_SECONDS = 600;
const OTP_MAX_ATTEMPTS = 5;
const otpKey = (email: string) => `pwreset:${email}`;

interface OtpRecord {
  hash: string;
  attempts: number;
}

/** Always succeeds from the caller's point of view: never reveals whether the account exists. */
export async function forgotPassword(email: string): Promise<void> {
  const user = await UserModel.findOne({ email, deletedAt: null }).select('name email status');
  if (!user || user.status === UserStatus.Blocked) return;
  const code = String(randomInt(0, 1_000_000)).padStart(6, '0');
  const record: OtpRecord = { hash: await bcrypt.hash(code, 10), attempts: 0 };
  await redis.set(otpKey(email), JSON.stringify(record), 'EX', OTP_TTL_SECONDS);
  await sendEmail({ to: user.email, template: 'otp', data: { name: user.name, code } });
}

export async function resetPassword(input: ResetPasswordBody): Promise<void> {
  const invalid = () => badRequest('Invalid or expired code', [{ field: 'code', message: 'Invalid or expired code' }]);
  const key = otpKey(input.email);
  const raw = await redis.get(key);
  if (!raw) throw invalid();
  const record = JSON.parse(raw) as OtpRecord;
  if (record.attempts >= OTP_MAX_ATTEMPTS) {
    await redis.del(key);
    throw invalid();
  }
  if (!(await bcrypt.compare(input.code, record.hash))) {
    record.attempts += 1;
    if (record.attempts >= OTP_MAX_ATTEMPTS) await redis.del(key);
    else await redis.set(key, JSON.stringify(record), 'KEEPTTL');
    throw invalid();
  }
  await redis.del(key);
  const user = await UserModel.findOne({ email: input.email, deletedAt: null });
  if (!user) throw invalid();
  user.set('passwordHash', await hashPassword(input.newPassword));
  user.mustChangePassword = false;
  await user.save();
  await revokeAllSessions(user.id as string);
}

export async function changePassword(authUser: AuthUser, input: ChangePasswordBody): Promise<AuthSession> {
  const user = await UserModel.findOne({ _id: authUser.id, deletedAt: null }).select('+passwordHash');
  if (!user) throw unauthorized();
  if (user.passwordHash && !(await bcrypt.compare(input.currentPassword, user.passwordHash))) {
    throw badRequest('Current password is incorrect', [{ field: 'currentPassword', message: 'Current password is incorrect' }]);
  }
  if (input.currentPassword === input.newPassword) {
    throw badRequest('The new password must be different', [{ field: 'newPassword', message: 'Choose a different password' }]);
  }
  user.set('passwordHash', await hashPassword(input.newPassword));
  user.mustChangePassword = false;
  await user.save();
  await revokeAllSessions(user.id as string);
  return issueSession(user);
}
