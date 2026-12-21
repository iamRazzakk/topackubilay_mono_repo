import type { NextFunction, Request, Response } from 'express';
import { redis } from '../../infra/cache/redis.js';
import { badRequest, conflict } from '../errors.js';

const TTL_SECONDS = 24 * 3600;

/**
 * Money-moving POSTs require an Idempotency-Key header. The first successful response
 * is stored for 24 h and replayed for retries with the same key.
 */
export async function requireIdempotency(request: Request, response: Response, next: NextFunction): Promise<void> {
  const key = request.header('Idempotency-Key')?.trim();
  if (!key || key.length > 200) return next(badRequest('Idempotency-Key header is required'));
  const redisKey = `idem:${request.user?.id ?? 'anon'}:${request.method}:${request.baseUrl}${request.path}:${key}`;

  const stored = await redis.get(redisKey);
  if (stored === 'processing') return next(conflict('This request is already being processed'));
  if (stored) {
    const { status, body } = JSON.parse(stored) as { status: number; body: unknown };
    response.setHeader('Idempotent-Replay', 'true');
    response.status(status).json(body);
    return;
  }
  const locked = await redis.set(redisKey, 'processing', 'EX', 60, 'NX');
  if (!locked) return next(conflict('This request is already being processed'));

  const json = response.json.bind(response);
  response.json = (body: unknown) => {
    if (response.statusCode < 500 && response.statusCode !== 409) {
      void redis.set(redisKey, JSON.stringify({ status: response.statusCode, body }), 'EX', TTL_SECONDS);
    } else {
      void redis.del(redisKey);
    }
    return json(body);
  };
  response.on('close', () => {
    if (!response.writableFinished) void redis.del(redisKey);
  });
  next();
}
