import type { Job } from 'bullmq';
import { logger } from '../config/logger.js';
import type { ScheduledJob } from '../infra/queue/queues.js';
import { runInspectionReminders } from '../modules/assets/reminders.js';
import { runDailyStatsRollup } from '../modules/dashboard/rollup.js';
import { runEscrowAutoRelease } from '../modules/jobs/autoRelease.js';
import { runSubscriptionExpiryCheck } from '../modules/subscriptions/expiry.js';

/** Cron-style platform tasks, registered as BullMQ job schedulers in worker.ts. All idempotent. */
export async function processScheduled(job: Job<ScheduledJob>): Promise<void> {
  const started = Date.now();
  switch (job.data.task) {
    case 'escrow-auto-release':
      await runEscrowAutoRelease();
      break;
    case 'asset-inspection-reminder':
      await runInspectionReminders();
      break;
    case 'subscription-expiry-check':
      await runSubscriptionExpiryCheck();
      break;
    case 'daily-stats-rollup':
      await runDailyStatsRollup();
      break;
  }
  logger.debug({ task: job.data.task, ms: Date.now() - started }, 'Scheduled task done');
}
