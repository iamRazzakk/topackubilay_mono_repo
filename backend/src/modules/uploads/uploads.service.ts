import { randomUUID } from 'node:crypto';
import { badRequest, forbidden } from '../../shared/errors.js';
import { createUploadUrl, getPublicUrl, getSignedUrl, isValidKey, objectExists, type Visibility } from '../../infra/storage/storage.js';
import { Role, type AuthUser } from '../auth/auth.types.js';

export const UploadPurposes = [
  'avatar',
  'company_logo',
  'cbe_document',
  'registration_document',
  'identity_document',
  'asset_image',
  'job_evidence',
  'chat_attachment',
] as const;
export type UploadPurpose = (typeof UploadPurposes)[number];

const MB = 1024 * 1024;
const IMAGES = ['image/jpeg', 'image/png', 'image/webp'];
const DOCUMENTS = ['application/pdf', ...IMAGES];

interface PurposeRule {
  visibility: Visibility;
  contentTypes: string[];
  maxBytes: number;
  /** Company-owned for company admins (key owner = company id). */
  companyOwned?: boolean;
}

export const PURPOSE_RULES: Record<UploadPurpose, PurposeRule> = {
  avatar: { visibility: 'public', contentTypes: IMAGES, maxBytes: 5 * MB },
  company_logo: { visibility: 'public', contentTypes: IMAGES, maxBytes: 5 * MB, companyOwned: true },
  cbe_document: { visibility: 'private', contentTypes: DOCUMENTS, maxBytes: 10 * MB },
  registration_document: { visibility: 'private', contentTypes: DOCUMENTS, maxBytes: 10 * MB, companyOwned: true },
  identity_document: { visibility: 'private', contentTypes: DOCUMENTS, maxBytes: 10 * MB, companyOwned: true },
  asset_image: { visibility: 'private', contentTypes: IMAGES, maxBytes: 10 * MB },
  job_evidence: { visibility: 'private', contentTypes: IMAGES, maxBytes: 10 * MB },
  chat_attachment: { visibility: 'private', contentTypes: DOCUMENTS, maxBytes: 10 * MB },
};

const EXTENSIONS: Record<string, string> = {
  'image/jpeg': 'jpg',
  'image/png': 'png',
  'image/webp': 'webp',
  'application/pdf': 'pdf',
};

const isPurpose = (value: string): value is UploadPurpose => (UploadPurposes as readonly string[]).includes(value);

/** Owner segment used in new keys for this user and purpose. */
function ownerIdFor(user: AuthUser, purpose: UploadPurpose): string {
  if (PURPOSE_RULES[purpose].companyOwned && user.role === Role.CompanyAdmin && user.companyId) return user.companyId;
  return user.id;
}

/** Owner segments this user may attach / read: own id, plus the company id for company admins. */
function ownerIdsOf(user: AuthUser): string[] {
  return user.role === Role.CompanyAdmin && user.companyId ? [user.id, user.companyId] : [user.id];
}

export interface ParsedKey {
  key: string;
  purpose: UploadPurpose;
  ownerId: string;
  visibility: Visibility;
}

/** Splits `<purpose>/<ownerId>/<file>`; null when the key is not one of ours. */
export function parseKey(key: string): ParsedKey | null {
  if (!isValidKey(key)) return null;
  const [purpose, ownerId, file, ...rest] = key.split('/');
  if (!purpose || !ownerId || !file || rest.length || !isPurpose(purpose)) return null;
  return { key, purpose, ownerId, visibility: PURPOSE_RULES[purpose].visibility };
}

export function visibilityOfKey(key: string): Visibility {
  return parseKey(key)?.visibility ?? 'private';
}

/**
 * Validates that a key from a request body was issued by /uploads/presign for one of
 * `purposes` and belongs to the caller (own user id, or the company id for company admins).
 * Throws 400 for a malformed / wrong-purpose key and 403 for someone else's key.
 */
export function assertOwnedKey(user: AuthUser, key: string, purposes: readonly UploadPurpose[] | UploadPurpose): ParsedKey {
  const parsed = parseKey(key);
  const allowed = typeof purposes === 'string' ? [purposes] : purposes;
  if (!parsed || !allowed.includes(parsed.purpose)) throw badRequest('Invalid file key');
  if (!ownerIdsOf(user).includes(parsed.ownerId)) throw forbidden('This file does not belong to you');
  return parsed;
}

/** assertOwnedKey + checks the file was actually uploaded. */
export async function assertUploadedKey(
  user: AuthUser,
  key: string,
  purposes: readonly UploadPurpose[] | UploadPurpose,
): Promise<ParsedKey> {
  const parsed = assertOwnedKey(user, key, purposes);
  if (!(await objectExists(parsed.key, parsed.visibility))) throw badRequest('File not uploaded yet');
  return parsed;
}

export interface PresignInput {
  purpose: UploadPurpose;
  contentType: string;
  size: number;
  fileName: string;
}

export function presignUpload(user: AuthUser, input: PresignInput) {
  const rule = PURPOSE_RULES[input.purpose];
  const contentType = input.contentType === 'image/jpg' ? 'image/jpeg' : input.contentType;
  if (!rule.contentTypes.includes(contentType)) {
    throw badRequest(`File type not allowed for ${input.purpose}`, [
      { field: 'contentType', message: `Allowed: ${rule.contentTypes.join(', ')}` },
    ]);
  }
  if (input.size > rule.maxBytes) {
    throw badRequest(`File is too large (max ${rule.maxBytes / MB} MB)`, [{ field: 'size', message: `Max ${rule.maxBytes} bytes` }]);
  }
  const key = `${input.purpose}/${ownerIdFor(user, input.purpose)}/${randomUUID()}.${EXTENSIONS[contentType] ?? 'bin'}`;
  const grant = createUploadUrl({ key, visibility: rule.visibility, contentType, maxBytes: rule.maxBytes });
  return {
    url: grant.url,
    key: grant.key,
    expiresIn: grant.expiresIn,
    method: grant.method,
    headers: grant.headers,
    fileName: input.fileName,
    visibility: grant.visibility,
  };
}

/** URL to read a file: public URL for public purposes, signed GET (5 min) for private ones. */
export function fileUrl(user: AuthUser, key: string): { url: string; expiresIn: number | null } {
  const parsed = parseKey(key);
  if (!parsed) throw badRequest('Invalid file key');
  if (parsed.visibility === 'public') return { url: getPublicUrl(parsed.key)!, expiresIn: null };
  if (user.role !== Role.Admin && !ownerIdsOf(user).includes(parsed.ownerId)) {
    throw forbidden('You cannot read this file');
  }
  const expiresIn = 300;
  return { url: getSignedUrl(parsed.key, expiresIn), expiresIn };
}
