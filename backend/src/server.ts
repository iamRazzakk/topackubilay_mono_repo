import { createServer } from 'node:http';
import { createApp } from './app.js';
import { env } from './config/env.js';
import { logger } from './config/logger.js';
import { redis } from './infra/cache/redis.js';
import { connectMongo, disconnectMongo } from './infra/db/mongo.js';
import { seedDatabase } from './infra/db/seed.js';
import { closeQueues } from './infra/queue/queues.js';
import { initSocket } from './infra/realtime/socket.js';
import { ensureBuckets } from './infra/storage/storage.js';

async function bootstrap(): Promise<void> {
  await connectMongo();
  await seedDatabase();
  await ensureBuckets();

  const httpServer = createServer(createApp());
  const io = initSocket(httpServer);

  httpServer.listen(env.PORT, () => logger.info(`API listening on :${env.PORT}${env.API_PREFIX}`));

  const shutdown = async (signal: string) => {
    logger.info({ signal }, 'Shutting down API');
    // Stop accepting connections, let in-flight requests finish, then close deps.
    await io.close();
    httpServer.close();
    await Promise.allSettled([closeQueues(), redis.quit(), disconnectMongo()]);
    process.exit(0);
  };
  process.on('SIGTERM', () => void shutdown('SIGTERM'));
  process.on('SIGINT', () => void shutdown('SIGINT'));
}

process.on('unhandledRejection', (reason) => logger.error({ err: reason }, 'Unhandled rejection'));

bootstrap().catch((error) => {
  logger.fatal({ err: error }, 'API failed to start');
  process.exit(1);
});
