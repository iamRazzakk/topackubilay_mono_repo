import { createWriteStream } from 'node:fs';
import { mkdir, rename, rm } from 'node:fs/promises';
import path from 'node:path';
import { pipeline } from 'node:stream/promises';
import { Transform } from 'node:stream';
import express, { Router, type Request, type Response } from 'express';
import { env } from '../../config/env.js';
import { filePath, isValidKey, verifySignedGet, verifyUploadToken } from './storage.js';

/**
 * Serves files stored on the VPS disk and receives presigned uploads.
 * Mounted at /files, before the JSON body parser (uploads are raw streams).
 *
 *   GET /files/<key>                               public file (avatar, logo)
 *   GET /files/private/<key>?expires=&sig=          private file, signed URL only
 *   PUT /files/upload/<token>                       upload body from /uploads/presign
 */
export const filesRouter = Router();

// Allow the dashboard and app (other origins) to display images; helmet defaults to same-origin.
filesRouter.use((_request, response, next) => {
  response.setHeader('Cross-Origin-Resource-Policy', 'cross-origin');
  next();
});

class SizeLimit extends Transform {
  private received = 0;
  constructor(private readonly maxBytes: number) {
    super();
  }
  override _transform(chunk: Buffer, _encoding: BufferEncoding, callback: (error?: Error | null, data?: Buffer) => void) {
    this.received += chunk.length;
    if (this.received > this.maxBytes) callback(Object.assign(new Error('File too large'), { status: 413 }));
    else callback(null, chunk);
  }
}

filesRouter.put('/upload/:token', async (request: Request, response: Response) => {
  const grant = verifyUploadToken(String(request.params.token));
  if (!grant) {
    response.status(403).json({ success: false, message: 'Upload link is invalid or expired', data: null });
    return;
  }
  const contentType = String(request.headers['content-type'] ?? '').split(';')[0]?.trim();
  if (contentType !== grant.contentType) {
    response.status(400).json({ success: false, message: `Content-Type must be ${grant.contentType}`, data: null });
    return;
  }
  const declared = Number(request.headers['content-length'] ?? 0);
  if (declared > grant.maxBytes) {
    response.status(413).json({ success: false, message: 'File too large', data: null });
    return;
  }

  const target = filePath(grant.key, grant.visibility);
  const temporary = `${target}.${process.pid}.${Date.now()}.part`;
  await mkdir(path.dirname(target), { recursive: true });
  try {
    await pipeline(request, new SizeLimit(grant.maxBytes), createWriteStream(temporary));
    await rename(temporary, target);
  } catch (error) {
    await rm(temporary, { force: true });
    const status = (error as { status?: number }).status ?? 500;
    response.status(status).json({ success: false, message: status === 413 ? 'File too large' : 'Upload failed', data: null });
    return;
  }
  response.status(200).json({ success: true, message: 'Uploaded', data: { key: grant.key } });
});

/** Strips the mount prefix and validates the remaining path as a storage key. */
function keyFrom(requestPath: string, prefix = ''): string | null {
  const key = decodeURIComponent(requestPath.slice(prefix.length)).replace(/^\/+/, '');
  return isValidKey(key) ? key : null;
}

filesRouter.get(/^\/private\/.+/, (request: Request, response: Response) => {
  const key = keyFrom(request.path, '/private');
  const { expires, sig } = request.query;
  if (!key || typeof expires !== 'string' || typeof sig !== 'string' || !verifySignedGet(key, expires, sig)) {
    response.status(403).json({ success: false, message: 'Link is invalid or expired', data: null });
    return;
  }
  response.setHeader('Cache-Control', 'private, max-age=300');
  response.sendFile(filePath(key, 'private'), { dotfiles: 'deny' }, (error) => {
    if (error && !response.headersSent) response.status(404).json({ success: false, message: 'File not found', data: null });
  });
});

filesRouter.use(
  express.static(path.join(path.resolve(env.FILES_DIR), 'public'), {
    dotfiles: 'deny',
    index: false,
    fallthrough: false,
    maxAge: '7d',
  }),
);
