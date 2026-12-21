import { createHmac, timingSafeEqual } from 'node:crypto';
import { mkdir, readFile, rm, stat, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';

/**
 * Local-disk file storage on the VPS (no S3).
 *
 *   <FILES_DIR>/public/<key>    avatars, logos      → GET <PUBLIC_URL>/files/<key>
 *   <FILES_DIR>/private/<key>   KYC, evidence, chat, invoices → short-lived signed URL
 *
 * The database stores only the key (e.g. `avatar/<userId>/<uuid>.png`), never a full URL,
 * so changing the server IP or domain only means changing PUBLIC_URL.
 *
 * Uploads keep the presigned-PUT contract the clients already use: `/uploads/presign`
 * returns a signed URL on this API (PUT /files/upload/<token>) instead of an S3 URL.
 */

export type Visibility = 'public' | 'private';

const ROOT = path.resolve(env.FILES_DIR);
const KEY_PATTERN = /^[A-Za-z0-9_-]+(?:\/[A-Za-z0-9_.-]+)+$/;
const signingKey = createHmac('sha256', env.JWT_ACCESS_SECRET).update('belwork:file-urls').digest();

const baseUrl = () => env.PUBLIC_URL.replace(/\/+$/, '');

export function isValidKey(key: string): boolean {
  return KEY_PATTERN.test(key) && !key.split('/').some((part) => part === '.' || part === '..');
}

/** Absolute path of a key on disk; throws if the key could escape the storage folder. */
export function filePath(key: string, visibility: Visibility): string {
  if (!isValidKey(key)) throw new Error(`Invalid storage key: ${key}`);
  const base = path.join(ROOT, visibility);
  const full = path.resolve(base, key);
  if (!full.startsWith(base + path.sep)) throw new Error(`Invalid storage key: ${key}`);
  return full;
}

function sign(value: string): string {
  return createHmac('sha256', signingKey).update(value).digest('base64url');
}

function safeEqual(a: string, b: string): boolean {
  const left = Buffer.from(a);
  const right = Buffer.from(b);
  return left.length === right.length && timingSafeEqual(left, right);
}

/** Creates the storage folders at boot (replaces the old S3 bucket setup). */
export async function ensureBuckets(): Promise<void> {
  await mkdir(path.join(ROOT, 'public'), { recursive: true });
  await mkdir(path.join(ROOT, 'private'), { recursive: true });
  logger.info({ dir: ROOT }, 'File storage ready');
}

/** Public URL for avatars / logos: <PUBLIC_URL>/files/<key>. */
export function getPublicUrl(key?: string | null): string | undefined {
  if (!key) return undefined;
  return `${baseUrl()}/files/${key}`;
}

/** Signed, expiring URL for a private file (default 5 minutes). */
export function getSignedUrl(key: string, expiresInSeconds = 300): string {
  const expires = Math.floor(Date.now() / 1000) + expiresInSeconds;
  const signature = sign(`get|${key}|${expires}`);
  return `${baseUrl()}/files/private/${key}?expires=${expires}&sig=${signature}`;
}

export function verifySignedGet(key: string, expires: string, signature: string): boolean {
  const expiresAt = Number(expires);
  if (!Number.isFinite(expiresAt) || expiresAt < Date.now() / 1000) return false;
  return safeEqual(sign(`get|${key}|${expiresAt}`), signature);
}

export interface UploadGrant {
  key: string;
  visibility: Visibility;
  contentType: string;
  maxBytes: number;
  expires: number;
}

/** Presigned upload: the client PUTs the raw file body to the returned URL. */
export function createUploadUrl(input: Omit<UploadGrant, 'expires'>, expiresInSeconds = 300) {
  const grant: UploadGrant = { ...input, expires: Math.floor(Date.now() / 1000) + expiresInSeconds };
  const payload = Buffer.from(JSON.stringify(grant)).toString('base64url');
  const token = `${payload}.${sign(`put|${payload}`)}`;
  return {
    url: `${baseUrl()}/files/upload/${token}`,
    key: input.key,
    expiresIn: expiresInSeconds,
    method: 'PUT' as const,
    headers: { 'Content-Type': input.contentType },
    visibility: input.visibility,
  };
}

export function verifyUploadToken(token: string): UploadGrant | null {
  const [payload, signature] = token.split('.');
  if (!payload || !signature || !safeEqual(sign(`put|${payload}`), signature)) return null;
  try {
    const grant = JSON.parse(Buffer.from(payload, 'base64url').toString('utf8')) as UploadGrant;
    if (grant.expires < Date.now() / 1000 || !isValidKey(grant.key)) return null;
    return grant;
  } catch {
    return null;
  }
}

/** Server-side write (e.g. invoice PDFs from the worker, multipart verification uploads). */
export async function putObject(key: string, body: Buffer | Uint8Array | string, visibility: Visibility = 'private'): Promise<string> {
  const target = filePath(key, visibility);
  await mkdir(path.dirname(target), { recursive: true });
  await writeFile(target, body);
  return key;
}

export async function getObject(key: string, visibility: Visibility = 'private'): Promise<Buffer> {
  return readFile(filePath(key, visibility));
}

export async function objectExists(key: string, visibility: Visibility = 'private'): Promise<boolean> {
  try {
    return (await stat(filePath(key, visibility))).isFile();
  } catch {
    return false;
  }
}

export async function deleteObject(key: string, visibility: Visibility = 'private'): Promise<void> {
  await rm(filePath(key, visibility), { force: true });
}
