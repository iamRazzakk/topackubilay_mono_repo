import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import { badRequest } from '../../shared/errors.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { loadPayoutAccount, recipientFor, requeueOnboardingPayouts } from './payout.service.js';
import { assertStripeConfigured } from './stripeCustomer.js';

function joinUrl(base: string, path: string): string {
  if (base.endsWith('/') || base.endsWith('://')) return `${base}${path}`;
  return `${base}/${path}`;
}

function returnUrls(user: AuthUser): { refresh: string; return: string } {
  if (user.role === Role.CompanyAdmin) {
    const base = joinUrl(env.DASHBOARD_URL, 'company/payments');
    return { refresh: `${base}?onboarding=refresh`, return: `${base}?onboarding=done` };
  }
  // Stripe only accepts http(s) URLs here, so the app's deep link goes through a small page
  // on this API (connectReturn.routes.ts) that sends the browser back into the app.
  const base = joinUrl(env.PUBLIC_URL, `${env.API_PREFIX.replace(/^\/+/, '')}/connect/return`);
  return { refresh: `${base}?onboarding=refresh`, return: `${base}?onboarding=done` };
}

/** `belwork://connect?onboarding=done|refresh`: where the return page sends the technician. */
export function appReturnLink(onboarding: string): string {
  const state = onboarding === 'refresh' ? 'refresh' : 'done';
  return `${joinUrl(env.APP_DEEP_LINK_URL, 'connect')}?onboarding=${state}`;
}

/** Creates the Connect account when missing and returns a Stripe-hosted onboarding link. */
export async function createOnboardingLink(user: AuthUser): Promise<{ url: string }> {
  assertStripeConfigured();
  const recipient = recipientFor(user);
  const { doc, email, name } = await loadPayoutAccount(recipient);
  if (!doc.stripeAccountId) {
    const account = await stripe.accounts.create(
      {
        country: 'BE',
        email,
        business_profile: { name },
        // Stripe carries negative-balance risk (`losses: stripe`): Stripe refuses new v1 accounts with the
        // platform as the losses collector. Belgian accounts need `card_payments` next to `transfers`
        // (the `recipient` agreement is not available from a US platform to BE).
        controller: {
          fees: { payer: 'application' },
          losses: { payments: 'stripe' },
          stripe_dashboard: { type: 'express' },
          requirement_collection: 'stripe',
        },
        capabilities: { transfers: { requested: true }, card_payments: { requested: true } },
        metadata: { recipientType: recipient.type, recipientId: recipient.id },
      },
      // Bump the version whenever the account parameters change: Stripe replays (or rejects) a reused key for 24 h.
      { idempotencyKey: `connect:v2:${recipient.type}:${recipient.id}` },
    );
    doc.stripeAccountId = account.id;
    doc.payoutsEnabled = Boolean(account.payouts_enabled);
    await doc.save();
  }
  const urls = returnUrls(user);
  const link = await stripe.accountLinks.create({
    account: doc.stripeAccountId,
    refresh_url: urls.refresh,
    return_url: urls.return,
    type: 'account_onboarding',
  });
  return { url: link.url };
}

/** Connect status (see App/test/fixtures/connect_status.json); refreshed from Stripe when an account exists. */
export async function connectStatus(user: AuthUser) {
  const recipient = recipientFor(user);
  const { doc } = await loadPayoutAccount(recipient);
  if (!doc.stripeAccountId) {
    return { hasAccount: false, payoutsEnabled: false, chargesEnabled: false, detailsSubmitted: false, requirementsDue: [] as string[] };
  }
  if (!stripeConfigured) {
    return {
      hasAccount: true,
      accountId: doc.stripeAccountId,
      payoutsEnabled: Boolean(doc.payoutsEnabled),
      chargesEnabled: false,
      detailsSubmitted: false,
      requirementsDue: [] as string[],
    };
  }
  const account = await stripe.accounts.retrieve(doc.stripeAccountId);
  const payoutsEnabled = Boolean(account.payouts_enabled);
  if (payoutsEnabled !== Boolean(doc.payoutsEnabled)) {
    doc.payoutsEnabled = payoutsEnabled;
    await doc.save();
    if (payoutsEnabled) {
      await requeueOnboardingPayouts(recipient.type, recipient.id).catch((error: unknown) =>
        logger.warn({ err: error }, 'Re-queueing payouts after onboarding failed'),
      );
    }
  }
  return {
    hasAccount: true,
    accountId: account.id,
    payoutsEnabled,
    chargesEnabled: Boolean(account.charges_enabled),
    detailsSubmitted: Boolean(account.details_submitted),
    requirementsDue: account.requirements?.currently_due ?? [],
  };
}

/** Login link to the Express dashboard of the connected account. */
export async function createDashboardLink(user: AuthUser): Promise<{ url: string }> {
  assertStripeConfigured();
  const { doc } = await loadPayoutAccount(recipientFor(user));
  if (!doc.stripeAccountId) throw badRequest('Set up your payout account first');
  const link = await stripe.accounts.createLoginLink(doc.stripeAccountId);
  return { url: link.url };
}
