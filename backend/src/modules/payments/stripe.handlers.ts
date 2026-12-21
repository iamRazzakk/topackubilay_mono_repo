import type Stripe from 'stripe';
import { logger } from '../../config/logger.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import type { StripeHandlerMap } from '../../jobs/stripeEvents.processor.js';
import { CompanyModel } from '../../models/company.model.js';
import { accounts, PayoutModel, recordLedger } from '../../models/finance.model.js';
import { JobModel, JobStatus, type JobDocument } from '../../models/job.model.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { inTransaction } from '../../shared/utils/transaction.js';
import { applyRefund } from '../jobs/jobs.service.js';
import { amountsOf } from '../jobs/amounts.js';
import { announceJob, transitionJob } from '../jobs/stateMachine.js';
import { notifyUsers } from '../notifications/notify.js';
import { providerUserIds } from '../providers/provider.service.js';
import { requeueOnboardingPayouts, resolveRecipient, type RecipientType } from './payout.service.js';

const idOf = (value: string | { id: string } | null | undefined): string | undefined =>
  typeof value === 'string' ? value : (value?.id ?? undefined);

async function findJobForIntent(intent: { id: string; metadata?: Stripe.Metadata | null }): Promise<JobDocument | null> {
  const byIntent = await JobModel.findOne({ 'escrow.paymentIntentId': intent.id });
  if (byIntent) return byIntent;
  const jobId = intent.metadata?.jobId;
  return jobId && /^[a-f0-9]{24}$/i.test(jobId) ? JobModel.findById(jobId) : null;
}

/** Card / Bancontact, from the charge when Stripe can be reached, else from the intent. */
async function paymentMethodOf(intent: Stripe.PaymentIntent, chargeId: string | undefined): Promise<string | undefined> {
  if (chargeId && stripeConfigured) {
    try {
      const charge = await stripe.charges.retrieve(chargeId);
      if (charge.payment_method_details?.type) return charge.payment_method_details.type;
    } catch (error) {
      logger.debug({ err: error, chargeId }, 'Charge lookup failed');
    }
  }
  return intent.payment_method_types?.[0];
}

async function onPaymentSucceeded(event: Stripe.Event): Promise<void> {
  const intent = event.data.object as Stripe.PaymentIntent;
  const job = await findJobForIntent(intent);
  if (!job) {
    logger.warn({ paymentIntentId: intent.id }, 'payment_intent.succeeded for unknown job');
    return;
  }
  if (job.status !== JobStatus.AwaitingPayment) return;

  const chargeId = idOf(intent.latest_charge as string | { id: string } | null | undefined);
  const paymentMethod = await paymentMethodOf(intent, chargeId);

  const funded = await inTransaction(async (session) => {
    const current = await JobModel.findById(job._id).session(session);
    if (!current || current.status !== JobStatus.AwaitingPayment) return null;
    if (!current.escrow?.paymentIntentId) current.set('escrow.paymentIntentId', intent.id);
    if (chargeId) current.set('escrow.chargeId', chargeId);
    if (paymentMethod) current.set('escrow.paymentMethod', paymentMethod);
    await transitionJob(current, JobStatus.EscrowFunded, null, `PaymentIntent ${intent.id}`, session);
    await recordLedger(
      {
        type: 'escrow_fund',
        jobId: current.id as string,
        debitAccount: accounts.customer(String(current.customerId)),
        creditAccount: accounts.escrow,
        amountCents: amountsOf(current).totalCents,
        provider: paymentMethod === 'bancontact' ? 'bancontact' : 'stripe',
        stripeRef: intent.id,
        idempotencyKey: `escrow_fund:${current.id as string}`,
      },
      session,
    );
    return current;
  });
  if (funded) await announceJob(funded, JobStatus.EscrowFunded);
}

async function onPaymentFailed(event: Stripe.Event): Promise<void> {
  const intent = event.data.object as Stripe.PaymentIntent;
  const job = await findJobForIntent(intent);
  if (!job || job.status !== JobStatus.AwaitingPayment) return;
  await notifyUsers([String(job.customerId)], {
    type: 'job.payment_failed',
    title: 'Payment failed',
    body: intent.last_payment_error?.message
      ? `Payment for ${job.code} failed: ${intent.last_payment_error.message}`
      : `Payment for ${job.code} failed. Please try again.`,
    data: { jobId: job.id as string },
  });
}

async function onChargeRefunded(event: Stripe.Event): Promise<void> {
  const charge = event.data.object as Stripe.Charge;
  if (!charge.refunded) return; // partial refunds are not modelled
  const paymentIntentId = idOf(charge.payment_intent as string | { id: string } | null);
  const job = paymentIntentId
    ? await JobModel.findOne({ 'escrow.paymentIntentId': paymentIntentId })
    : await JobModel.findOne({ 'escrow.chargeId': charge.id });
  if (!job || job.status === JobStatus.Refunded) return;
  if (job.status !== JobStatus.Disputed && job.status !== JobStatus.EscrowFunded) {
    logger.warn({ jobId: job.id, status: job.status }, 'charge.refunded for a job that cannot be refunded');
    return;
  }
  const refundId = charge.refunds?.data?.[0]?.id;
  await applyRefund(job, { refundId, by: null, note: 'Refunded in Stripe' });
}

async function onAccountUpdated(event: Stripe.Event): Promise<void> {
  const account = event.data.object as Stripe.Account;
  const payoutsEnabled = Boolean(account.payouts_enabled);
  const targets: Array<{ type: RecipientType; id: string; was: boolean }> = [];

  const profile = await TechnicianProfileModel.findOne({ stripeAccountId: account.id });
  if (profile) {
    targets.push({ type: 'technician', id: String(profile.userId), was: Boolean(profile.payoutsEnabled) });
    if (profile.payoutsEnabled !== payoutsEnabled) {
      profile.payoutsEnabled = payoutsEnabled;
      await profile.save();
    }
  }
  const company = await CompanyModel.findOne({ stripeAccountId: account.id });
  if (company) {
    targets.push({ type: 'company', id: company.id as string, was: Boolean(company.payoutsEnabled) });
    if (company.payoutsEnabled !== payoutsEnabled) {
      company.payoutsEnabled = payoutsEnabled;
      await company.save();
    }
  }
  if (!payoutsEnabled) return;
  for (const target of targets) {
    const count = await requeueOnboardingPayouts(target.type, target.id);
    if (!target.was) {
      const recipient = await resolveRecipient(target);
      await notifyUsers(recipient.notifyUserIds, {
        type: 'connect.payouts_enabled',
        title: 'Payouts enabled',
        body: count ? `Your payout account is ready. ${count} pending payout(s) are on their way.` : 'Your payout account is ready.',
      });
    }
  }
}

async function onTransferReversed(event: Stripe.Event): Promise<void> {
  const transfer = event.data.object as Stripe.Transfer;
  const payout = await PayoutModel.findOne({ stripeTransferId: transfer.id });
  logger.warn({ transferId: transfer.id, payoutId: payout?.id }, 'Stripe transfer reversed');
  if (!payout) return;
  const recipient = await resolveRecipient({ type: payout.recipientType, id: payout.recipientId });
  await notifyUsers(recipient.notifyUserIds, {
    type: 'payout.reversed',
    title: 'Payout reversed',
    body: 'A payout to your account was reversed. Contact support if you have questions.',
    data: { payoutId: payout.id as string },
  });
}

async function onPayoutFailed(event: Stripe.Event): Promise<void> {
  const payout = event.data.object as Stripe.Payout;
  const accountId = event.account;
  logger.warn({ payoutId: payout.id, accountId, failure: payout.failure_message }, 'Stripe payout to bank failed');
  if (!accountId) return;
  const [profile, company] = await Promise.all([
    TechnicianProfileModel.findOne({ stripeAccountId: accountId }).select('userId').lean(),
    CompanyModel.findOne({ stripeAccountId: accountId }).select('_id').lean(),
  ]);
  const userIds = [
    ...(profile ? [String(profile.userId)] : []),
    ...(company ? await providerUserIds({ type: 'company', id: company._id }) : []),
  ];
  await notifyUsers(userIds, {
    type: 'payout.failed',
    title: 'Bank payout failed',
    body: payout.failure_message ?? 'Stripe could not pay out to your bank account. Check your payout details.',
  });
}

export const paymentStripeHandlers: StripeHandlerMap = {
  'payment_intent.succeeded': onPaymentSucceeded,
  'payment_intent.payment_failed': onPaymentFailed,
  'charge.refunded': onChargeRefunded,
  'account.updated': onAccountUpdated,
  'transfer.reversed': onTransferReversed,
  'payout.failed': onPayoutFailed,
};
