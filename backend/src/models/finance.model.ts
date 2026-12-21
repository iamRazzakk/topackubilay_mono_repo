import { Schema, model, type ClientSession, type HydratedDocument, type InferSchemaType, Types } from 'mongoose';

/**
 * Double-entry ledger. Every money movement writes one entry with a debit
 * and a credit account; balances are sums. The unique idempotencyKey makes
 * repeated webhook / job processing harmless.
 *
 * Accounts: customer:<id> · escrow · provider:<type>:<id> · platform:commission · platform:subscriptions · stripe
 */
export const LedgerType = ['escrow_fund', 'escrow_release', 'commission', 'refund', 'payout', 'subscription'] as const;

const ledgerEntrySchema = new Schema(
  {
    type: { type: String, enum: LedgerType, required: true },
    jobId: { type: Types.ObjectId, ref: 'Job' },
    debitAccount: { type: String, required: true },
    creditAccount: { type: String, required: true },
    amountCents: { type: Number, required: true, min: 0 },
    currency: { type: String, default: 'eur' },
    provider: { type: String, enum: ['stripe', 'bancontact'], default: 'stripe' },
    stripeRef: { type: String },
    idempotencyKey: { type: String, required: true },
  },
  { timestamps: true, collection: 'ledger_entries' },
);
ledgerEntrySchema.index({ idempotencyKey: 1 }, { unique: true });
ledgerEntrySchema.index({ jobId: 1 });
ledgerEntrySchema.index({ type: 1, createdAt: -1 });
ledgerEntrySchema.index({ creditAccount: 1, createdAt: -1 });
ledgerEntrySchema.index({ debitAccount: 1, createdAt: -1 });

export const LedgerEntryModel = model('LedgerEntry', ledgerEntrySchema);

export interface LedgerInput {
  type: (typeof LedgerType)[number];
  jobId?: Types.ObjectId | string;
  debitAccount: string;
  creditAccount: string;
  amountCents: number;
  provider?: 'stripe' | 'bancontact';
  stripeRef?: string;
  idempotencyKey: string;
}

/** Inserts an entry once; a duplicate idempotencyKey is silently ignored. */
export async function recordLedger(entry: LedgerInput, session?: ClientSession): Promise<void> {
  if (entry.amountCents <= 0) return;
  await LedgerEntryModel.updateOne(
    { idempotencyKey: entry.idempotencyKey },
    { $setOnInsert: entry },
    { upsert: true, session },
  );
}

export const accounts = {
  customer: (id: string) => `customer:${id}`,
  escrow: 'escrow',
  provider: (type: string, id: string) => `provider:${type}:${id}`,
  commission: 'platform:commission',
  subscriptions: 'platform:subscriptions',
  external: 'stripe',
};

export const PayoutStatus = ['pending', 'paid', 'failed'] as const;

const payoutSchema = new Schema(
  {
    recipientType: { type: String, enum: ['technician', 'company'], required: true },
    recipientId: { type: Types.ObjectId, required: true },
    recipientName: { type: String, required: true },
    jobId: { type: Types.ObjectId, ref: 'Job' },
    amountCents: { type: Number, required: true, min: 0 },
    currency: { type: String, default: 'eur' },
    method: { type: String, default: 'Stripe' },
    stripeAccountId: { type: String },
    stripeTransferId: { type: String },
    status: { type: String, enum: PayoutStatus, default: 'pending' },
    failureReason: { type: String },
    attempts: { type: Number, default: 0 },
    paidAt: { type: Date },
  },
  { timestamps: true },
);
payoutSchema.index({ status: 1, createdAt: -1 });
payoutSchema.index({ recipientId: 1, createdAt: -1 });
payoutSchema.index({ stripeTransferId: 1 }, { sparse: true });
payoutSchema.index({ jobId: 1 }, { unique: true, sparse: true });

export type PayoutDocument = HydratedDocument<InferSchemaType<typeof payoutSchema>>;
export const PayoutModel = model('Payout', payoutSchema);
