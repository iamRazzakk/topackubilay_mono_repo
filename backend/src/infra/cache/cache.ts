import { logger } from '../../config/logger.js';
import { redis } from './redis.js';

const PREFIX = 'cache:';

/** Read-through cache for read-heavy, rarely changed data. Falls back to the loader on Redis errors. */
export async function cached<T>(key: string, ttlSeconds: number, load: () => Promise<T>): Promise<T> {
  try {
    const hit = await redis.get(PREFIX + key);
    if (hit !== null) return JSON.parse(hit) as T;
  } catch (error) {
    logger.warn({ err: error, key }, 'Cache read failed');
  }
  const value = await load();
  try {
    await redis.set(PREFIX + key, JSON.stringify(value), 'EX', ttlSeconds);
  } catch (error) {
    logger.warn({ err: error, key }, 'Cache write failed');
  }
  return value;
}

export async function invalidate(...keys: string[]): Promise<void> {
  if (!keys.length) return;
  try {
    await redis.del(...keys.map((key) => PREFIX + key));
  } catch (error) {
    logger.warn({ err: error, keys }, 'Cache invalidate failed');
  }
}
