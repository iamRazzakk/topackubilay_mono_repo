import { Schema, model, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';
import { providerRefSchema } from './shared.js';

/**
 * A job is created when the customer accepts a quotation. It carries the
 * escrow and the full lifecycle (see modules/jobs/stateMachine.ts).
 */
export const JobStatus = {
  AwaitingPayment: 'AWAITING_PAYMENT',
  EscrowFunded: 'ESCROW_FUNDED',
  Assigned: 'ASSIGNED',
  InProgress: 'IN_PROGRESS',
  EvidenceSubmitted: 'EVIDENCE_SUBMITTED',
  Completed: 'COMPLETED',
  PaidOut: 'PAID_OUT',
  Disputed: 'DISPUTED',
  Refunded: 'REFUNDED',
  Cancelled: 'CANCELLED',
} as const;
export type JobStatus = (typeof JobStatus)[keyof typeof JobStatus];

const evidenceSchema = new Schema({
  note: { type: String, maxlength: 2000 },
  summary: { type: String, maxlength: 2000 },
  photoKeys: [{ type: String }],
  submittedBy: { type: Types.ObjectId, ref: 'User' },
  submittedAt: { type: Date, default: Date.now },
});

const jobSchema = new Schema(
  {
    code: { type: String, required: true },
    customerId: { type: Types.ObjectId, ref: 'User', required: true },
    provider: { type: providerRefSchema, required: true },
    assignedEmployeeId: { type: Types.ObjectId, ref: 'User' },
    quotationId: { type: Types.ObjectId, ref: 'Quotation', required: true },
    conversationId: { type: Types.ObjectId, ref: 'Conversation' },
    assetId: { type: Types.ObjectId, ref: 'Asset' },
    title: { type: String, required: true },
    category: { type: String },
    description: { type: String },
    address: { type: String },
    scheduledFor: { type: Date },
    status: { type: String, enum: Object.values(JobStatus), default: JobStatus.AwaitingPayment },
    statusHistory: [
      {
        _id: false,
        status: { type: String, enum: Object.values(JobStatus) },
        at: { type: Date, default: Date.now },
        by: { type: Types.ObjectId, ref: 'User' },
        note: { type: String },
      },
    ],
    amounts: {
      subtotalCents: { type: Number, required: true },
      vatCents: { type: Number, required: true },
      totalCents: { type: Number, required: true },
      commissionCents: { type: Number, required: true },
      providerAmountCents: { type: Number, required: true },
      currency: { type: String, default: 'eur' },
    },
    escrow: {
      paymentIntentId: { type: String },
      chargeId: { type: String },
      paymentMethod: { type: String },
      fundedAt: { type: Date },
      releasedAt: { type: Date },
      refundedAt: { type: Date },
      refundId: { type: String },
    },
    evidence: [evidenceSchema],
    revisions: [
      {
        _id: false,
        text: { type: String, maxlength: 2000 },
        at: { type: Date, default: Date.now },
      },
    ],
    dispute: {
      reason: { type: String },
      openedBy: { type: Types.ObjectId, ref: 'User' },
      openedAt: { type: Date },
      resolution: { type: String, enum: ['released', 'refunded'] },
      resolvedBy: { type: Types.ObjectId, ref: 'User' },
      resolvedAt: { type: Date },
    },
    startedAt: { type: Date },
    evidenceSubmittedAt: { type: Date },
    completedAt: { type: Date },
    payoutId: { type: Types.ObjectId, ref: 'Payout' },
    invoice: {
      number: { type: String },
      key: { type: String },
      issuedAt: { type: Date },
    },
    reviewedByCustomer: { type: Boolean, default: false },
    reviewedByProvider: { type: Boolean, default: false },
  },
  { timestamps: true },
);

jobSchema.index({ code: 1 }, { unique: true });
jobSchema.index({ customerId: 1, status: 1, createdAt: -1 });
jobSchema.index({ 'provider.id': 1, status: 1, createdAt: -1 });
jobSchema.index({ assignedEmployeeId: 1, status: 1, scheduledFor: 1 });
jobSchema.index({ status: 1, evidenceSubmittedAt: 1 });
jobSchema.index({ 'escrow.paymentIntentId': 1 }, { sparse: true });
jobSchema.index({ quotationId: 1 }, { unique: true });

export type JobDocument = HydratedDocument<InferSchemaType<typeof jobSchema>>;
export const JobModel = model('Job', jobSchema);
