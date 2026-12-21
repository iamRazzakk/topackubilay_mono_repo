import { randomUUID } from 'node:crypto';
import jwt from 'jsonwebtoken';
import { env } from '../../config/env.js';
import { redis } from '../../infra/cache/redis.js';
import type { AuthUser, Role } from './auth.types.js';

/**
 * Access token: short-lived JWT (JWT_ACCESS_TTL). Refresh token: JWT bound to a Redis
 * session and rotated on every use (a reused old refresh token revokes the session).
 * Logout / block / password change delete sessions, which also kills access tokens
 * because `authenticate` checks the session still exists.
 */

const UNITS: Record<string, number> = { s: 1, m: 60, h: 3600, d: 86400, w: 604800 };
export function durationSeconds(value: string): number {
  const match = /^(\d+)\s*([smhdw])?$/.exec(value.trim());
  if (!match) throw new Error(`Invalid duration: ${value}`);
  return Number(match[1]) * UNITS[match[2] ?? 's']!;
}

const accessTtl = durationSeconds(env.JWT_ACCESS_TTL);
const refreshTtl = durationSeconds(env.JWT_REFRESH_TTL);

const sessionKey = (sid: string) => `session:${sid}`;
const userSessionsKey = (userId: string) => `user-sessions:${userId}`;

interface SessionRecord {
  userId: string;
  jti: string;
}

interface AccessClaims {
  sub: string;
  role: Role;
  cid?: string;
  sid: string;
}

interface RefreshClaims {
  sub: string;
  sid: string;
  jti: string;
}

export interface TokenPair {
  token: string;
  refreshToken: string;
}

export interface SessionSubject {
  id: string;
  role: Role;
  companyId?: string | null;
}

function sign(subject: SessionSubject, sid: string, jti: string): TokenPair {
  const access: AccessClaims = { sub: subject.id, role: subject.role, sid, ...(subject.companyId ? { cid: subject.companyId } : {}) };
  const token = jwt.sign(access, env.JWT_ACCESS_SECRET, { expiresIn: accessTtl });
  const refresh: RefreshClaims = { sub: subject.id, sid, jti };
  const refreshToken = jwt.sign(refresh, env.JWT_REFRESH_SECRET, { expiresIn: refreshTtl });
  return { token, refreshToken };
}

/** New session (login / register). */
export async function createSession(subject: SessionSubject): Promise<TokenPair> {
  const sid = randomUUID();
  const jti = randomUUID();
  const record: SessionRecord = { userId: subject.id, jti };
  await redis
    .multi()
    .set(sessionKey(sid), JSON.stringify(record), 'EX', refreshTtl)
    .sadd(userSessionsKey(subject.id), sid)
    .expire(userSessionsKey(subject.id), refreshTtl)
    .exec();
  return sign(subject, sid, jti);
}

/** Verifies a refresh token and rotates it. Returns null when invalid, expired or reused. */
export async function rotateRefreshToken(
  refreshToken: string,
  loadSubject: (userId: string) => Promise<SessionSubject | null>,
): Promise<TokenPair | null> {
  let claims: RefreshClaims;
  try {
    claims = jwt.verify(refreshToken, env.JWT_REFRESH_SECRET) as RefreshClaims;
  } catch {
    return null;
  }
  const raw = await redis.get(sessionKey(claims.sid));
  if (!raw) return null;
  const record = JSON.parse(raw) as SessionRecord;
  if (record.jti !== claims.jti || record.userId !== claims.sub) {
    await revokeSession(claims.sid, claims.sub); // token reuse: kill the session
    return null;
  }
  const subject = await loadSubject(claims.sub);
  if (!subject) {
    await revokeSession(claims.sid, claims.sub);
    return null;
  }
  const jti = randomUUID();
  await redis.set(sessionKey(claims.sid), JSON.stringify({ userId: subject.id, jti } satisfies SessionRecord), 'EX', refreshTtl);
  return sign(subject, claims.sid, jti);
}

export async function revokeSession(sid: string, userId?: string): Promise<void> {
  await redis.del(sessionKey(sid));
  if (userId) await redis.srem(userSessionsKey(userId), sid);
}

/** Signs the user out everywhere (block, password change / reset, delete). */
export async function revokeAllSessions(userId: string): Promise<void> {
  const sids = await redis.smembers(userSessionsKey(userId));
  if (sids.length) await redis.del(...sids.map(sessionKey));
  await redis.del(userSessionsKey(userId));
}

/** Returns the user for a valid access token whose session is still alive. */
export async function verifyAccessToken(token: string): Promise<AuthUser | null> {
  let claims: AccessClaims;
  try {
    claims = jwt.verify(token, env.JWT_ACCESS_SECRET) as AccessClaims;
  } catch {
    return null;
  }
  if (!(await redis.exists(sessionKey(claims.sid)))) return null;
  return { id: claims.sub, role: claims.role, companyId: claims.cid, sessionId: claims.sid };
}
