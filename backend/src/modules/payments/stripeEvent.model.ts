import { Schema, model } from 'mongoose';

/** Inbox of verified Stripe webhook events; `eventId` unique makes redelivery a no-op. */
const stripeEventSchema = new Schema(
  {
    eventId: { type: String, required: true },
    type: { type: String, required: true },
    payload: { type: Schema.Types.Mixed, required: true },
    status: { type: String, enum: ['pending', 'processed', 'failed', 'ignored'], default: 'pending' },
    attempts: { type: Number, default: 0 },
    lastError: { type: String },
    processedAt: { type: Date },
  },
  { timestamps: true, collection: 'stripe_events' },
);
stripeEventSchema.index({ eventId: 1 }, { unique: true });
stripeEventSchema.index({ status: 1, createdAt: -1 });

export const StripeEventModel = model('StripeEvent', stripeEventSchema);
