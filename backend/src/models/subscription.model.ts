import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';

export const PackageAudience = ['customer', 'technician', 'company'] as const;
export const PackageInterval = ['monthly', 'yearly'] as const;

/** Membership tiers configured by the Super Admin; each paid one maps to a Stripe Price. */
const subscriptionPackageSchema = new Schema(
  {
    packageId: { type: String, required: true, trim: true },
    name: { type: String, required: true, trim: true, maxlength: 80 },
    priceCents: { type: Number, required: true, min: 0 },
    currency: { type: String, default: 'eur' },
    audience: { type: String, enum: PackageAudience, required: true },
    interval: { type: String, enum: PackageInterval, default: 'monthly' },
    durationMonths: { type: Number, enum: [1, 3, 6, 12], default: 1 },
    features: [{ type: String, maxlength: 200 }],
    stripeProductId: { type: String },
    stripePriceId: { type: String },
    isActive: { type: Boolean, default: true },
  },
  { timestamps: true, collection: 'subscription_packages' },
);
subscriptionPackageSchema.index({ packageId: 1 }, { unique: true });

export type SubscriptionPackageDocument = HydratedDocument<InferSchemaType<typeof subscriptionPackageSchema>>;
export const SubscriptionPackageModel = model('SubscriptionPackage', subscriptionPackageSchema);

const subscriptionSchema = new Schema(
  {
    userId: { type: Types.ObjectId, ref: 'User', required: true },
    packageId: { type: Types.ObjectId, ref: 'SubscriptionPackage', required: true },
    stripeSubscriptionId: { type: String },
    stripeCustomerId: { type: String },
    status: { type: String, default: 'incomplete' }, // mirrors Stripe: active, trialing, past_due, canceled, incomplete...
    currentPeriodEnd: { type: Date },
    cancelAtPeriodEnd: { type: Boolean, default: false },
  },
  { timestamps: true },
);
subscriptionSchema.index({ userId: 1, status: 1 });
subscriptionSchema.index({ packageId: 1, status: 1 });
subscriptionSchema.index({ stripeSubscriptionId: 1 }, { unique: true, sparse: true });

export type SubscriptionDocument = HydratedDocument<InferSchemaType<typeof subscriptionSchema>>;
export const SubscriptionModel = model('Subscription', subscriptionSchema);
