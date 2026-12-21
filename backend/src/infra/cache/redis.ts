import { Redis } from 'ioredis';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';

/** Separate connections per role (app, queues, workers, socket pub/sub, emitter); BullMQ needs maxRetriesPerRequest=null. */
export function createRedisConnection(name: string): Redis {
  const connection = new Redis(env.REDIS_URL, { connectionName: `belwork:${name}`, maxRetriesPerRequest: null, enableReadyCheck: true });
  connection.on('error', (error) => logger.error({ err: error, connection: name }, 'Redis error'));
  return connection;
}

/** Shared app connection: cache, rate limits, sessions, OTPs, idempotency. */
export const redis = createRedisConnection('app');
