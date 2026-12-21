import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { pointSchema, Urgency } from './shared.js';

/**
 * Customer home asset (Planner → Registered Assets) or a one-off request.
 *  - annual_recurring: inspection every year in `month`/`day`
 *  - dispatch: needs a technician now (emergency / SOS)
 * Open assets are the "job opportunities" technicians and companies see.
 */
export const AssetKind = ['annual_recurring', 'dispatch'] as const;
export const AssetStatus = ['open', 'in_progress', 'closed'] as const;

const assetSchema = new Schema(
  {
    customerId: { type: Types.ObjectId, ref: 'User', required: true },
    name: { type: String, required: true, trim: true, maxlength: 120 },
    categoryId: { type: Types.ObjectId, ref: 'ServiceCategory' },
    kind: { type: String, enum: AssetKind, default: 'annual_recurring' },
    month: { type: Number, min: 1, max: 12 },
    day: { type: Number, min: 1, max: 31 },
    urgency: { type: String, enum: Urgency, default: 'medium' },
    description: { type: String, maxlength: 2000 },
    imageKeys: [{ type: String }],
    address: { type: String },
    location: { type: pointSchema, default: undefined },
    nextInspectionAt: { type: Date },
    lastReminderAt: { type: Date },
    status: { type: String, enum: AssetStatus, default: 'open' },
    deletedAt: { type: Date, default: null },
  },
  { timestamps: true },
);

assetSchema.index({ customerId: 1, createdAt: -1 });
assetSchema.index({ status: 1, kind: 1, createdAt: -1 });
assetSchema.index({ location: '2dsphere' }, { sparse: true });
assetSchema.index({ nextInspectionAt: 1 });

export type AssetDocument = HydratedDocument<InferSchemaType<typeof assetSchema>>;
export const AssetModel = model('Asset', assetSchema);

/** Next occurrence of month/day from today (this year or next). */
export function computeNextInspection(month?: number | null, day?: number | null, from = new Date()): Date | undefined {
  if (!month) return undefined;
  const target = new Date(Date.UTC(from.getUTCFullYear(), month - 1, day ?? 1));
  if (target < from) target.setUTCFullYear(target.getUTCFullYear() + 1);
  return target;
}
