import type { Job } from 'bullmq';
import type Stripe from 'stripe';
import type { StripeEventJob } from '../infra/queue/queues.js';
import { paymentStripeHandlers } from '../modules/payments/stripe.handlers.js';
import { StripeEventModel } from '../modules/payments/stripeEvent.model.js';
import { subscriptionStripeHandlers } from '../modules/subscriptions/stripe.handlers.js';

export type StripeEventHandler = (event: Stripe.Event) => Promise<void>;
export type StripeHandlerMap = Partial<Record<Stripe.Event.Type, StripeEventHandler>>;

/**
 * Dispatcher. Each domain registers its handlers in its own module:
 *  - modules/payments/stripe.handlers.ts      escrow, refunds, Connect accounts, transfers, payouts
 *  - modules/subscriptions/stripe.handlers.ts Billing (subscriptions, invoices)
 * Handlers must be idempotent: check current state before writing.
 */
const handlers: StripeHandlerMap = { ...paymentStripeHandlers, ...subscriptionStripeHandlers };

export async function processStripeEvent(job: Job<StripeEventJob>): Promise<void> {
  const record = await StripeEventModel.findOne({ eventId: job.data.eventId });
  if (!record || record.status === 'processed' || record.status === 'ignored') return;

  const event = record.payload as Stripe.Event;
  const handler = handlers[event.type];

  if (!handler) {
    record.status = 'ignored';
    await record.save();
    return;
  }

  try {
    await handler(event);
    record.status = 'processed';
    record.processedAt = new Date();
    record.lastError = undefined;
  } catch (error) {
    record.status = 'failed';
    record.lastError = error instanceof Error ? error.message : String(error);
    throw error; // BullMQ retries with backoff
  } finally {
    record.attempts += 1;
    await record.save();
  }
}
