import { Schema, model, type HydratedDocument, type InferSchemaType } from 'mongoose';

/** Service categories managed in Super Admin → Setting; shown on app home + technician catalogue. */
const serviceCategorySchema = new Schema(
  {
    name: { type: String, required: true, trim: true, maxlength: 80 },
    nameLower: { type: String, required: true },
    iconKey: { type: String },
    startingRateCents: { type: Number },
    sortOrder: { type: Number, default: 0 },
    isActive: { type: Boolean, default: true },
  },
  { timestamps: true, collection: 'service_categories' },
);
serviceCategorySchema.index({ nameLower: 1 }, { unique: true });
serviceCategorySchema.pre('validate', function setLower() {
  this.nameLower = this.name?.toLowerCase();
});

export type ServiceCategoryDocument = HydratedDocument<InferSchemaType<typeof serviceCategorySchema>>;
export const ServiceCategoryModel = model('ServiceCategory', serviceCategorySchema);

/** Regional subsidy grants (Super Admin → Grants; customer → Regional Subsidy Tracker). */
export const GrantRegion = ['all', 'brussels', 'flanders', 'wallonia'] as const;

const grantSchema = new Schema(
  {
    amountCents: { type: Number, required: true, min: 0 },
    title: { type: String, required: true, trim: true, maxlength: 120 },
    subtitle: { type: String, trim: true, maxlength: 200 },
    learnMoreUrl: { type: String, trim: true },
    category: { type: String, enum: GrantRegion, default: 'all' },
    subsidyFor: { type: String, trim: true, maxlength: 80 },
  },
  { timestamps: true },
);
grantSchema.index({ category: 1, createdAt: -1 });

export type GrantDocument = HydratedDocument<InferSchemaType<typeof grantSchema>>;
export const GrantModel = model('Grant', grantSchema);

/** Policy pages (terms / privacy / about); HTML sanitised before saving. */
export const ContentType = ['terms', 'privacy', 'about'] as const;

const siteContentSchema = new Schema(
  {
    type: { type: String, enum: ContentType, required: true },
    content: { type: String, default: '' },
    updatedBy: { type: Schema.Types.ObjectId, ref: 'User' },
  },
  { timestamps: true, collection: 'site_content' },
);
siteContentSchema.index({ type: 1 }, { unique: true });
export const SiteContentModel = model('SiteContent', siteContentSchema);

/** Key/value platform settings (subscriptions.enabled, escrow.autoReleaseHours, costs.summary, ...). */
const settingSchema = new Schema(
  {
    key: { type: String, required: true },
    value: { type: Schema.Types.Mixed },
  },
  { timestamps: true },
);
settingSchema.index({ key: 1 }, { unique: true });
export const SettingModel = model('Setting', settingSchema);

/** Monotonic counters for human-readable sequential codes (invoice numbers must be gapless per year). */
const counterSchema = new Schema({ _id: { type: String, required: true }, seq: { type: Number, default: 0 } });
export const CounterModel = model('Counter', counterSchema);

export async function nextSequence(name: string): Promise<number> {
  const counter = await CounterModel.findOneAndUpdate({ _id: name }, { $inc: { seq: 1 } }, { upsert: true, new: true });
  return counter.seq;
}
