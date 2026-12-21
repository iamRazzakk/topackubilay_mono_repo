import type Stripe from 'stripe';
import { logger } from '../../config/logger.js';
import type { StripeHandlerMap } from '../../jobs/stripeEvents.processor.js';
import { accounts, recordLedger } from '../../models/finance.model.js';
import { SubscriptionModel } from '../../models/subscription.model.js';
import { syncSubscriptionFromStripe } from './subscriptions.service.js';

async function onSubscriptionChanged(event: Stripe.Event): Promise<void> {
  const subscription = event.data.object as Stripe.Subscription;
  await syncSubscriptionFromStripe(subscription, event.type === 'customer.subscription.deleted' ? 'canceled' : undefined);
}

function subscriptionIdOf(invoice: Stripe.Invoice): string | undefined {
  const ref = invoice.parent?.subscription_details?.subscription;
  if (ref) return typeof ref === 'string' ? ref : ref.id;
  const legacy = (invoice as unknown as { subscription?: string | { id: string } | null }).subscription;
  return legacy ? (typeof legacy === 'string' ? legacy : legacy.id) : undefined;
}

/** Subscription revenue: stripe → platform:subscriptions, once per invoice. */
async function onInvoicePaid(event: Stripe.Event): Promise<void> {
  const invoice = event.data.object as Stripe.Invoice;
  const subscriptionId = subscriptionIdOf(invoice);
  if (!subscriptionId || !invoice.id) return;
  await recordLedger({
    type: 'subscription',
    debitAccount: accounts.external,
    creditAccount: accounts.subscriptions,
    amountCents: invoice.amount_paid,
    stripeRef: invoice.id,
    idempotencyKey: `subscription:${invoice.id}`,
  });
  // The first payment activates an incomplete subscription; customer.subscription.updated follows with the details.
  const result = await SubscriptionModel.updateOne(
    { stripeSubscriptionId: subscriptionId, status: { $in: ['incomplete', 'past_due'] } },
    { $set: { status: 'active' } },
  );
  if (result.modifiedCount) logger.info({ subscriptionId }, 'Subscription activated by invoice.paid');
}

export const subscriptionStripeHandlers: StripeHandlerMap = {
  'customer.subscription.created': onSubscriptionChanged,
  'customer.subscription.updated': onSubscriptionChanged,
  'customer.subscription.deleted': onSubscriptionChanged,
  'invoice.paid': onInvoicePaid,
};
