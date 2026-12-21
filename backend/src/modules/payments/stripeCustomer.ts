import { env } from '../../config/env.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import { UserModel } from '../../models/user.model.js';
import { badRequest, notFound } from '../../shared/errors.js';

/** API version the mobile Stripe SDK (PaymentSheet) expects for ephemeral keys. */
export const EPHEMERAL_KEY_API_VERSION = '2024-06-20';

export const STRIPE_NOT_CONFIGURED = 'Payments are not configured on this server (Stripe API key missing).';

export function assertStripeConfigured(): void {
  if (!stripeConfigured) throw badRequest(STRIPE_NOT_CONFIGURED);
}

/** Returns the user's Stripe customer id, creating (and saving) the customer when missing. */
export async function ensureStripeCustomer(userId: string): Promise<string> {
  const user = await UserModel.findById(userId);
  if (!user) throw notFound('User not found');
  if (user.stripeCustomerId) return user.stripeCustomerId;
  const customer = await stripe.customers.create(
    { email: user.email, name: user.name, metadata: { userId: user.id as string } },
    { idempotencyKey: `customer:${user.id as string}` },
  );
  user.stripeCustomerId = customer.id;
  await user.save();
  return customer.id;
}

/** Ephemeral key secret for the mobile PaymentSheet. */
export async function createEphemeralKey(customerId: string): Promise<string> {
  const key = await stripe.ephemeralKeys.create({ customer: customerId }, { apiVersion: EPHEMERAL_KEY_API_VERSION });
  return key.secret ?? '';
}

export const publishableKey = () => env.STRIPE_PUBLISHABLE_KEY ?? '';
