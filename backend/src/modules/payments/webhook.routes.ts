import express, { Router } from 'express';
import type Stripe from 'stripe';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import { stripe } from '../../infra/payment/stripe.js';
import { enqueueStripeEvent } from '../../infra/queue/queues.js';
import { StripeEventModel } from './stripeEvent.model.js';

/** Stripe webhook intake: verify signature on the raw body → store once → enqueue → 200. */
export const stripeWebhookRouter = Router();

stripeWebhookRouter.post('/', express.raw({ type: 'application/json', limit: '1mb' }), async (request, response) => {
  const signature = request.header('stripe-signature');
  const raw = Buffer.isBuffer(request.body) ? request.body : Buffer.from('');
  let event: Stripe.Event;
  try {
    if (!signature) throw new Error('Missing stripe-signature header');
    event = stripe.webhooks.constructEvent(raw, signature, env.STRIPE_WEBHOOK_SECRET);
  } catch (error) {
    logger.warn({ err: error }, 'Stripe webhook rejected');
    response.status(400).json({ success: false, message: 'Invalid Stripe signature', data: null });
    return;
  }

  await StripeEventModel.updateOne(
    { eventId: event.id },
    { $setOnInsert: { eventId: event.id, type: event.type, payload: event, status: 'pending' } },
    { upsert: true },
  );
  await enqueueStripeEvent(event.id);
  response.status(200).json({ received: true });
});
