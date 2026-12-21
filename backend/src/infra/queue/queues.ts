import { Queue, type JobsOptions } from 'bullmq';
import { createRedisConnection } from '../cache/redis.js';

export enum QueueName {
  Email = 'email',
  StripeEvents = 'stripe-events',
  Payouts = 'payouts',
  Notifications = 'notifications',
  Scheduled = 'scheduled',
}

export type EmailTemplate =
  | 'welcome'
  | 'credentials'
  | 'otp'
  | 'technician_approved'
  | 'technician_rejected'
  | 'company_verification_approved'
  | 'company_verification_rejected'
  | 'invoice'
  | 'generic';

export interface EmailJob {
  to: string;
  template: EmailTemplate;
  subject?: string;
  data: Record<string, string | number | undefined>;
}

export interface NotificationJob {
  userId: string;
  type: string;
  title: string;
  body: string;
  data?: Record<string, string>;
}

export interface PayoutJob {
  payoutId: string;
}

export interface StripeEventJob {
  eventId: string;
}

export interface ScheduledJob {
  task: 'escrow-auto-release' | 'asset-inspection-reminder' | 'subscription-expiry-check' | 'daily-stats-rollup';
}

const connection = createRedisConnection('queues');

const defaults: JobsOptions = {
  attempts: 5,
  backoff: { type: 'exponential', delay: 5_000 },
  removeOnComplete: { age: 24 * 3600, count: 1000 },
  removeOnFail: { age: 7 * 24 * 3600 },
};

export const emailQueue = new Queue<EmailJob>(QueueName.Email, { connection, defaultJobOptions: defaults });
export const stripeEventsQueue = new Queue<StripeEventJob>(QueueName.StripeEvents, { connection, defaultJobOptions: defaults });
export const payoutsQueue = new Queue<PayoutJob>(QueueName.Payouts, { connection, defaultJobOptions: defaults });
export const notificationsQueue = new Queue<NotificationJob>(QueueName.Notifications, {
  connection,
  defaultJobOptions: { ...defaults, attempts: 3 },
});
export const scheduledQueue = new Queue<ScheduledJob>(QueueName.Scheduled, {
  connection,
  defaultJobOptions: { ...defaults, attempts: 2 },
});

export async function enqueueEmail(job: EmailJob): Promise<void> {
  await emailQueue.add(job.template, job);
}

export async function enqueueNotification(job: NotificationJob): Promise<void> {
  await notificationsQueue.add(job.type, job);
}

/** One queued job per payout id at a time (a retry after completion gets a new job id). */
export async function enqueuePayout(payoutId: string, retry = false): Promise<void> {
  await payoutsQueue.add('payout', { payoutId }, { jobId: retry ? `payout-${payoutId}-${Date.now()}` : `payout-${payoutId}` });
}

/** jobId = eventId, so a webhook delivered twice is processed once. */
export async function enqueueStripeEvent(eventId: string): Promise<void> {
  await stripeEventsQueue.add('stripe-event', { eventId }, { jobId: eventId });
}

export async function closeQueues(): Promise<void> {
  await Promise.allSettled([emailQueue, stripeEventsQueue, payoutsQueue, notificationsQueue, scheduledQueue].map((queue) => queue.close()));
  await connection.quit().catch(() => undefined);
}
