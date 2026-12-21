import { Worker, type Processor } from 'bullmq';
import { env } from './config/env.js';
import { logger } from './config/logger.js';
import { createRedisConnection, redis } from './infra/cache/redis.js';
import { connectMongo, disconnectMongo } from './infra/db/mongo.js';
import { QueueName, closeQueues, scheduledQueue, type ScheduledJob } from './infra/queue/queues.js';
import { processEmail } from './jobs/email.processor.js';
import { processNotification } from './jobs/notifications.processor.js';
import { processPayout } from './jobs/payouts.processor.js';
import { processScheduled } from './jobs/scheduled.processor.js';
import { processStripeEvent } from './jobs/stripeEvents.processor.js';

/**
 * Background worker process. Scale horizontally by running more replicas;
 * BullMQ guarantees each job is handed to exactly one worker at a time.
 */
const processors: Array<{ queue: QueueName; processor: Processor; concurrency: number }> = [
  { queue: QueueName.Email, processor: processEmail, concurrency: env.WORKER_CONCURRENCY },
  { queue: QueueName.StripeEvents, processor: processStripeEvent, concurrency: 5 },
  { queue: QueueName.Scheduled, processor: processScheduled, concurrency: 1 },
  { queue: QueueName.Payouts, processor: processPayout, concurrency: 3 },
  { queue: QueueName.Notifications, processor: processNotification, concurrency: env.WORKER_CONCURRENCY },
];

async function bootstrap(): Promise<void> {
  await connectMongo();

  const workers = processors.map(({ queue, processor, concurrency }) => {
    const worker = new Worker(queue, processor, { connection: createRedisConnection(`worker:${queue}`), concurrency });
    worker.on('failed', (job, error) =>
      logger.error({ queue, jobId: job?.id, attempts: job?.attemptsMade, err: error }, 'Job failed'),
    );
    return worker;
  });

  // Repeatable jobs are upserted by key, so every replica can register them safely.
  const schedules: Array<{ task: ScheduledJob['task']; pattern: string }> = [
    { task: 'escrow-auto-release', pattern: '*/15 * * * *' },
    { task: 'asset-inspection-reminder', pattern: '0 8 * * *' },
    { task: 'subscription-expiry-check', pattern: '30 * * * *' },
    { task: 'daily-stats-rollup', pattern: '*/30 * * * *' },
  ];
  for (const { task, pattern } of schedules) {
    await scheduledQueue.upsertJobScheduler(task, { pattern, tz: 'Europe/Brussels' }, { name: task, data: { task } });
  }

  logger.info({ queues: processors.map((entry) => entry.queue) }, 'Worker started');

  const shutdown = async (signal: string) => {
    logger.info({ signal }, 'Shutting down worker');
    await Promise.allSettled(workers.map((worker) => worker.close()));
    await Promise.allSettled([closeQueues(), redis.quit(), disconnectMongo()]);
    process.exit(0);
  };
  process.on('SIGTERM', () => void shutdown('SIGTERM'));
  process.on('SIGINT', () => void shutdown('SIGINT'));
}

bootstrap().catch((error) => {
  logger.fatal({ err: error }, 'Worker failed to start');
  process.exit(1);
});
