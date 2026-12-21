import { Router } from 'express';
import { redis } from '../../infra/cache/redis.js';
import { isMongoReady } from '../../infra/db/mongo.js';

export const healthRouter = Router();

healthRouter.get('/live', (_request, response) => {
  response.json({ success: true, message: 'live', data: { uptime: process.uptime() } });
});

healthRouter.get('/ready', async (_request, response) => {
  const mongo = isMongoReady();
  const redisOk = await redis.ping().then((reply) => reply === 'PONG').catch(() => false);
  const ready = mongo && redisOk;
  response.status(ready ? 200 : 503).json({ success: ready, message: ready ? 'ready' : 'not ready', data: { mongo, redis: redisOk } });
});
