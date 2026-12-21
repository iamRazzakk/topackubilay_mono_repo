import Stripe from 'stripe';
import { env } from '../../config/env.js';

export const stripe = new Stripe(env.STRIPE_SECRET_KEY, {
  maxNetworkRetries: 2,
  timeout: 20_000,
  appInfo: { name: 'belwork-backend' },
});

/** Keys like sk_test_replace_me cannot reach Stripe; callers return a clear error instead of a 500. */
export const stripeConfigured = !/replace|change.?me|^sk_(test|live)_x+$/i.test(env.STRIPE_SECRET_KEY);
