import Stripe from 'stripe';
import { logger } from '../../config/logger.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import { SubscriptionModel } from '../../models/subscription.model.js';
import { syncSubscriptionFromStripe } from './subscriptions.service.js';

const GRACE_MS = 24 * 3600 * 1000;

/**
 * Hourly safety net for missed webhooks: subscriptions still marked active after
 * currentPeriodEnd + 1 day are re-read from Stripe (or marked expired without Stripe). Idempotent.
 */
export async function runSubscriptionExpiryCheck(): Promise<void> {
  const cutoff = new Date(Date.now() - GRACE_MS);
  const stale = await SubscriptionModel.find({
    status: { $in: ['active', 'trialing', 'past_due'] },
    currentPeriodEnd: { $lt: cutoff },
  }).limit(500);

  for (const subscription of stale) {
    try {
      if (stripeConfigured && subscription.stripeSubscriptionId) {
        try {
          const remote = await stripe.subscriptions.retrieve(subscription.stripeSubscriptionId);
          await syncSubscriptionFromStripe(remote);
        } catch (error) {
          if (error instanceof Stripe.errors.StripeInvalidRequestError && error.statusCode === 404) {
            await SubscriptionModel.updateOne({ _id: subscription._id }, { $set: { status: 'canceled' } });
          } else {
            throw error;
          }
        }
      } else {
        await SubscriptionModel.updateOne({ _id: subscription._id, status: subscription.status }, { $set: { status: 'expired' } });
      }
    } catch (error) {
      logger.warn({ err: error, subscriptionId: subscription.id }, 'Subscription expiry check failed');
    }
  }
}
