import type { Job } from 'bullmq';
import Stripe from 'stripe';
import { logger } from '../config/logger.js';
import { stripe } from '../infra/payment/stripe.js';
import type { PayoutJob } from '../infra/queue/queues.js';
import { accounts, PayoutModel, recordLedger } from '../models/finance.model.js';
import { JobModel, JobStatus } from '../models/job.model.js';
import { generateInvoice } from '../modules/jobs/invoice.service.js';
import { announceJob, transitionJob } from '../modules/jobs/stateMachine.js';
import { notifyUsers } from '../modules/notifications/notify.js';
import { resolveRecipient } from '../modules/payments/payout.service.js';
import { inTransaction } from '../shared/utils/transaction.js';

const ONBOARDING_INCOMPLETE = 'Recipient has not completed Stripe onboarding';

function isTransientStripeError(error: unknown): boolean {
  return (
    error instanceof Stripe.errors.StripeConnectionError ||
    error instanceof Stripe.errors.StripeRateLimitError ||
    (error instanceof Stripe.errors.StripeAPIError && (error.statusCode ?? 500) >= 500)
  );
}

/**
 * Moves the provider's share of a completed job from the platform balance
 * to their connected account (Stripe Transfer), then marks the job PAID_OUT.
 */
export async function processPayout(job: Job<PayoutJob>): Promise<void> {
  const payout = await PayoutModel.findById(job.data.payoutId);
  if (!payout || payout.status === 'paid') return;

  const jobDoc = payout.jobId ? await JobModel.findById(payout.jobId) : null;
  if (jobDoc) {
    try {
      await generateInvoice(jobDoc.id);
    } catch (error) {
      logger.warn({ err: error, jobId: jobDoc.id }, 'Invoice generation failed; continuing with payout');
    }
  }

  const recipient = await resolveRecipient({ type: payout.recipientType, id: payout.recipientId });
  if (!recipient.stripeAccountId || !recipient.payoutsEnabled) {
    const alreadyNotified = payout.failureReason === ONBOARDING_INCOMPLETE;
    payout.status = 'failed';
    payout.failureReason = ONBOARDING_INCOMPLETE;
    payout.attempts += 1;
    await payout.save();
    if (!alreadyNotified) {
      await notifyUsers(recipient.notifyUserIds, {
        type: 'payout.onboarding_required',
        title: 'Set up payouts to get paid',
        body: 'You have earnings waiting. Complete your Stripe payout setup so we can transfer them.',
        data: { payoutId: payout.id },
      });
    }
    return;
  }

  let transfer: Stripe.Transfer;
  try {
    transfer = await stripe.transfers.create(
      {
        amount: payout.amountCents,
        currency: payout.currency ?? 'eur',
        destination: recipient.stripeAccountId,
        transfer_group: payout.jobId ? String(payout.jobId) : undefined,
        source_transaction: jobDoc?.escrow?.chargeId ?? undefined,
        description: jobDoc ? `Belwork payout for ${jobDoc.code}` : 'Belwork payout',
        metadata: { payoutId: payout.id, jobId: payout.jobId ? String(payout.jobId) : '' },
      },
      { idempotencyKey: `transfer:${payout.id}` },
    );
  } catch (error) {
    payout.status = 'failed';
    payout.failureReason = error instanceof Error ? error.message.slice(0, 500) : 'Transfer failed';
    payout.stripeAccountId = recipient.stripeAccountId;
    payout.attempts += 1;
    await payout.save();
    if (isTransientStripeError(error)) throw error; // BullMQ retries with backoff
    logger.error({ err: error, payoutId: payout.id }, 'Payout transfer rejected by Stripe');
    return;
  }

  const paidJob = await inTransaction(async (session) => {
    const current = await PayoutModel.findById(payout._id).session(session);
    if (!current || current.status === 'paid') return null;
    current.status = 'paid';
    current.stripeTransferId = transfer.id;
    current.stripeAccountId = recipient.stripeAccountId;
    current.failureReason = undefined;
    current.paidAt = new Date();
    current.attempts += 1;
    await current.save({ session });

    await recordLedger(
      {
        type: 'payout',
        jobId: current.jobId ?? undefined,
        debitAccount: accounts.provider(current.recipientType, String(current.recipientId)),
        creditAccount: accounts.external,
        amountCents: current.amountCents,
        stripeRef: transfer.id,
        idempotencyKey: `payout:${current.id}`,
      },
      session,
    );

    if (!current.jobId) return null;
    const relatedJob = await JobModel.findById(current.jobId).session(session);
    if (!relatedJob || relatedJob.status !== JobStatus.Completed) return null;
    relatedJob.payoutId = current._id;
    await transitionJob(relatedJob, JobStatus.PaidOut, null, `Transferred ${transfer.id}`, session);
    return relatedJob;
  });

  if (paidJob) await announceJob(paidJob, JobStatus.PaidOut);
  logger.info({ payoutId: payout.id, transferId: transfer.id }, 'Payout transferred');
}
