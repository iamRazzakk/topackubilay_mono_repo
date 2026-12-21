import type { NextFunction, Request, Response } from 'express';
import { RateLimiterRedis, RateLimiterRes } from 'rate-limiter-flexible';
import { env } from '../../config/env.js';
import { redis } from '../../infra/cache/redis.js';
import { tooMany } from '../errors.js';

function limiter(keyPrefix: string, points: number, duration: number) {
  const store = new RateLimiterRedis({ storeClient: redis, keyPrefix, points, duration });
  return async (request: Request, response: Response, next: NextFunction) => {
    if (env.NODE_ENV === 'test') return next();
    try {
      await store.consume(request.ip ?? 'unknown');
      next();
    } catch (rejection) {
      if (rejection instanceof RateLimiterRes) {
        response.setHeader('Retry-After', Math.ceil(rejection.msBeforeNext / 1000));
        return next(tooMany());
      }
      next(); // Redis down: fail open rather than take the API down
    }
  };
}

/** 300 requests / minute / IP. */
export const globalRateLimit = limiter('rl:global', 300, 60);
/** 10 requests / minute / IP on login, register, password reset. */
export const authRateLimit = limiter('rl:auth', 10, 60);
