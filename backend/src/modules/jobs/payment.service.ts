import type Stripe from 'stripe';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import { JobModel, JobStatus, type JobDocument } from '../../models/job.model.js';
import { AppError, badRequest, conflict } from '../../shared/errors.js';
import { toEuros } from '../../shared/utils/money.js';
import { createEphemeralKey, ensureStripeCustomer, publishableKey, STRIPE_NOT_CONFIGURED } from '../payments/stripeCustomer.js';
import { amountsOf } from './amounts.js';

export const PAYMENT_START_ERROR = 'Payment could not be started. Try again from the job.';

export interface PaymentParams {
  paymentIntentId: string;
  clientSecret: string;
  ephemeralKey: string;
  customerId: string;
  publishableKey: string;
  amount: number;
  currency: string;
}

const REUSABLE: Stripe.PaymentIntent.Status[] = ['requires_payment_method', 'requires_confirmation', 'requires_action'];

/**
 * PaymentSheet parameters for a job awaiting payment: reuses the job's PaymentIntent while it is
 * still usable, otherwise creates one (idempotency key `pi:<jobId>`). Stores escrow.paymentIntentId.
 */
export async function startJobPayment(job: JobDocument): Promise<PaymentParams> {
  if (!stripeConfigured) throw badRequest(STRIPE_NOT_CONFIGURED);
  if (job.status !== JobStatus.AwaitingPayment) throw conflict('This job is not awaiting payment');

  const jobId = job.id as string;
  const customerId = await ensureStripeCustomer(String(job.customerId));
  const currency = env.STRIPE_CURRENCY.toLowerCase();
  const amount = amountsOf(job).totalCents;

  let intent: Stripe.PaymentIntent | null = null;
  let idempotencyKey = `pi:${jobId}`;
  const existingId = job.escrow?.paymentIntentId;
  if (existingId) {
    try {
      const existing = await stripe.paymentIntents.retrieve(existingId);
      if (existing.status === 'succeeded' || existing.status === 'processing') {
        throw conflict('This job is already paid or the payment is being processed');
      }
      const sameCustomer = (typeof existing.customer === 'string' ? existing.customer : existing.customer?.id) === customerId;
      if (REUSABLE.includes(existing.status) && existing.amount === amount && sameCustomer) intent = existing;
      else idempotencyKey = `pi:${jobId}:${Date.now()}`;
    } catch (error) {
      if (error instanceof AppError) throw error;
      logger.warn({ err: error, jobId }, 'Stored PaymentIntent could not be reused');
      idempotencyKey = `pi:${jobId}:${Date.now()}`;
    }
  }

  if (!intent) {
    intent = await stripe.paymentIntents.create(
      {
        amount,
        currency,
        allowed_payment_method_types: ['card', 'bancontact'],
        customer: customerId,
        transfer_group: jobId,
        description: `Belwork ${job.code}`,
        metadata: { jobId, customerId: String(job.customerId) },
      },
      { idempotencyKey },
    );
    await JobModel.updateOne({ _id: job._id }, { $set: { 'escrow.paymentIntentId': intent.id } });
    job.set('escrow.paymentIntentId', intent.id);
  }

  const ephemeralKey = await createEphemeralKey(customerId);
  return {
    paymentIntentId: intent.id,
    clientSecret: intent.client_secret ?? '',
    ephemeralKey,
    customerId,
    publishableKey: publishableKey(),
    amount: toEuros(amount),
    currency: currency.toUpperCase(),
  };
}

/** Best-effort cancel of the job's PaymentIntent (job cancelled before payment). */
export async function cancelJobPayment(job: JobDocument): Promise<void> {
  const paymentIntentId = job.escrow?.paymentIntentId;
  if (!paymentIntentId || !stripeConfigured) return;
  try {
    await stripe.paymentIntents.cancel(paymentIntentId);
  } catch (error) {
    logger.warn({ err: error, jobId: job.id }, 'PaymentIntent cancel failed');
  }
}
