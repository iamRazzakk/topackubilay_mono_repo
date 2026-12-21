import type { NextFunction, Request, Response } from 'express';
import type { AuthUser, Role } from '../../modules/auth/auth.types.js';
import { verifyAccessToken } from '../../modules/auth/session.service.js';
import { forbidden, unauthorized } from '../errors.js';

function bearer(request: Request): string | undefined {
  const header = request.headers.authorization;
  return header?.startsWith('Bearer ') ? header.slice(7).trim() : undefined;
}

/** Requires a valid access token; sets req.user. */
export async function authenticate(request: Request, _response: Response, next: NextFunction): Promise<void> {
  const token = bearer(request);
  if (!token) return next(unauthorized());
  const user = await verifyAccessToken(token);
  if (!user) return next(unauthorized('Session expired, please sign in again'));
  request.user = user;
  next();
}

/** Sets req.user when a valid token is sent; never rejects. */
export async function optionalAuth(request: Request, _response: Response, next: NextFunction): Promise<void> {
  const token = bearer(request);
  if (token) request.user = (await verifyAccessToken(token)) ?? undefined;
  next();
}

/** Role guard; use after authenticate. */
export function authorize(...roles: Role[]) {
  return (request: Request, _response: Response, next: NextFunction) => {
    if (!request.user) return next(unauthorized());
    if (!roles.includes(request.user.role)) return next(forbidden());
    next();
  };
}

/** For handlers after authenticate: req.user is always set there. */
export function currentUser(request: Request): AuthUser {
  if (!request.user) throw unauthorized();
  return request.user;
}

/** company_admin / employee company id from the token (never from the request). */
export function currentCompanyId(request: Request): string {
  const companyId = currentUser(request).companyId;
  if (!companyId) throw forbidden('No company is linked to this account');
  return companyId;
}
