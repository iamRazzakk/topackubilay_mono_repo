import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { providerRefSchema } from './shared.js';

/** Itemised quotation (Devis). Totals are computed on the server only (shared/utils/money.ts). */
export const QuotationStatus = ['sent', 'accepted', 'declined', 'withdrawn'] as const;

const quotationSchema = new Schema(
  {
    conversationId: { type: Types.ObjectId, ref: 'Conversation', required: true },
    customerId: { type: Types.ObjectId, ref: 'User', required: true },
    provider: { type: providerRefSchema, required: true },
    createdBy: { type: Types.ObjectId, ref: 'User', required: true },
    assetId: { type: Types.ObjectId, ref: 'Asset' },
    title: { type: String, required: true, maxlength: 160 },
    description: { type: String, maxlength: 2000 },
    laborHours: { type: Number, required: true, min: 0 },
    hourlyRateCents: { type: Number, required: true, min: 0 },
    partsCents: { type: Number, required: true, min: 0 },
    materialCents: { type: Number, required: true, min: 0 },
    vatRate: { type: Number, enum: [6, 21], required: true },
    laborCents: { type: Number, required: true },
    subtotalCents: { type: Number, required: true },
    vatCents: { type: Number, required: true },
    totalCents: { type: Number, required: true },
    currency: { type: String, default: 'eur' },
    status: { type: String, enum: QuotationStatus, default: 'sent' },
    jobId: { type: Types.ObjectId, ref: 'Job' },
    respondedAt: { type: Date },
  },
  { timestamps: true },
);

quotationSchema.index({ conversationId: 1, createdAt: -1 });
quotationSchema.index({ customerId: 1, status: 1, createdAt: -1 });
quotationSchema.index({ 'provider.id': 1, status: 1 });
quotationSchema.index({ assetId: 1, status: 1 });

export type QuotationDocument = HydratedDocument<InferSchemaType<typeof quotationSchema>>;
export const QuotationModel = model('Quotation', quotationSchema);
