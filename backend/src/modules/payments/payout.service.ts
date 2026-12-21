import { Types } from 'mongoose';
import { stripe } from '../../infra/payment/stripe.js';
import { enqueuePayout } from '../../infra/queue/queues.js';
import { CompanyModel } from '../../models/company.model.js';
import { PayoutModel, type PayoutDocument } from '../../models/finance.model.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import { ProviderType } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { badRequest, conflict, forbidden, notFound } from '../../shared/errors.js';
import { escapeRegex, toPage, type Page } from '../../shared/http.js';
import { toEuros } from '../../shared/utils/money.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { providerUserIds } from '../providers/provider.service.js';
import { assertStripeConfigured } from './stripeCustomer.js';

export type RecipientType = 'technician' | 'company';

export interface Recipient {
  name: string;
  stripeAccountId?: string;
  payoutsEnabled: boolean;
  notifyUserIds: string[];
}

/** Who receives a payout: technician (user id → TechnicianProfile) or company (company id). */
export async function resolveRecipient(input: { type: string; id: Types.ObjectId | string }): Promise<Recipient> {
  const id = String(input.id);
  if (input.type === ProviderType.Company) {
    const company = await CompanyModel.findById(id).select('name stripeAccountId payoutsEnabled').lean();
    return {
      name: company?.name ?? 'Company',
      stripeAccountId: company?.stripeAccountId ?? undefined,
      payoutsEnabled: Boolean(company?.payoutsEnabled),
      notifyUserIds: await providerUserIds({ type: ProviderType.Company, id }),
    };
  }
  const [user, profile] = await Promise.all([
    UserModel.findById(id).select('name').lean(),
    TechnicianProfileModel.findOne({ userId: id }).select('stripeAccountId payoutsEnabled').lean(),
  ]);
  return {
    name: user?.name ?? 'Technician',
    stripeAccountId: profile?.stripeAccountId ?? undefined,
    payoutsEnabled: Boolean(profile?.payoutsEnabled),
    notifyUserIds: [id],
  };
}

/** The payout recipient the signed-in technician / company admin acts for. */
export function recipientFor(user: AuthUser): { type: RecipientType; id: string } {
  if (user.role === Role.Technician) return { type: 'technician', id: user.id };
  if (user.role === Role.CompanyAdmin && user.companyId) return { type: 'company', id: user.companyId };
  throw forbidden('Only technicians and company admins receive payouts');
}

/** Account doc holding stripeAccountId / payoutsEnabled for a recipient. */
export async function loadPayoutAccount(recipient: { type: RecipientType; id: string }) {
  if (recipient.type === 'company') {
    const company = await CompanyModel.findById(recipient.id);
    if (!company) throw notFound('Company not found');
    return { doc: company, name: company.name, email: company.email };
  }
  const [profile, user] = await Promise.all([TechnicianProfileModel.findOne({ userId: recipient.id }), UserModel.findById(recipient.id)]);
  if (!profile || !user) throw notFound('Technician profile not found');
  return { doc: profile, name: user.name, email: user.email };
}

// ---------- Presenters ----------

export function toPublicPayout(payout: PayoutDocument, extra?: { jobCode?: string }) {
  return {
    id: payout.id as string,
    recipientName: payout.recipientName,
    recipientType: payout.recipientType,
    recipientId: String(payout.recipientId),
    transactionId: payout.stripeTransferId ?? '',
    accountId: payout.stripeAccountId ?? '',
    method: payout.method ?? 'Stripe',
    amount: toEuros(payout.amountCents),
    currency: (payout.currency ?? 'eur').toUpperCase(),
    status: payout.status,
    failureReason: payout.failureReason ?? undefined,
    attempts: payout.attempts,
    jobId: payout.jobId ? String(payout.jobId) : undefined,
    jobCode: extra?.jobCode,
    createdAt: payout.createdAt,
    paidAt: payout.paidAt ?? undefined,
  };
}

async function jobCodes(payouts: PayoutDocument[]): Promise<Map<string, string>> {
  const ids = payouts.map((payout) => payout.jobId).filter((id): id is Types.ObjectId => Boolean(id));
  if (!ids.length) return new Map();
  const jobs = await JobModel.find({ _id: { $in: ids } }).select('code').lean();
  return new Map(jobs.map((job) => [String(job._id), job.code]));
}

// ---------- Earnings (technician / company admin) ----------

const ESCROW_STATUSES = [JobStatus.EscrowFunded, JobStatus.Assigned, JobStatus.InProgress, JobStatus.EvidenceSubmitted, JobStatus.Disputed];

export async function earningsSummary(user: AuthUser) {
  const recipient = recipientFor(user);
  const recipientId = new Types.ObjectId(recipient.id);
  const [byStatus, escrowJobs, account] = await Promise.all([
    PayoutModel.aggregate<{ _id: string; amount: number; count: number }>([
      { $match: { recipientType: recipient.type, recipientId } },
      { $group: { _id: '$status', amount: { $sum: '$amountCents' }, count: { $sum: 1 } } },
    ]),
    JobModel.aggregate<{ amount: number; count: number }>([
      { $match: { 'provider.type': recipient.type, 'provider.id': recipientId, status: { $in: ESCROW_STATUSES } } },
      { $group: { _id: null, amount: { $sum: '$amounts.providerAmountCents' }, count: { $sum: 1 } } },
    ]),
    loadPayoutAccount(recipient).catch(() => null),
  ]);
  const paid = byStatus.find((row) => row._id === 'paid');
  const unpaid = byStatus.filter((row) => row._id !== 'paid');
  const escrow = escrowJobs[0];
  return {
    netEarning: toEuros(paid?.amount ?? 0),
    pending: toEuros(unpaid.reduce((sum, row) => sum + row.amount, 0) + (escrow?.amount ?? 0)),
    paidJobs: paid?.count ?? 0,
    pendingJobs: unpaid.reduce((sum, row) => sum + row.count, 0) + (escrow?.count ?? 0),
    currency: 'EUR',
    hasPayoutAccount: Boolean(account?.doc.stripeAccountId),
    payoutsEnabled: Boolean(account?.doc.payoutsEnabled),
  };
}

export async function listRecipientPayouts(user: AuthUser, options: { page: number; limit: number; status?: string }): Promise<Page<ReturnType<typeof toPublicPayout>>> {
  const recipient = recipientFor(user);
  const filter: Record<string, unknown> = { recipientType: recipient.type, recipientId: new Types.ObjectId(recipient.id) };
  if (options.status) filter.status = options.status;
  const [docs, total] = await Promise.all([
    PayoutModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((options.page - 1) * options.limit)
      .limit(options.limit),
    PayoutModel.countDocuments(filter),
  ]);
  return toPage(
    docs.map((doc) => toPublicPayout(doc)),
    options.page,
    options.limit,
    total,
  );
}

/** Pays out the connected account's available EUR balance to its bank. */
export async function withdrawAvailable(user: AuthUser, requestKey: string) {
  assertStripeConfigured();
  const recipient = recipientFor(user);
  const { doc } = await loadPayoutAccount(recipient);
  if (!doc.stripeAccountId) throw badRequest('Set up your payout account first');
  if (!doc.payoutsEnabled) throw badRequest('Your payout account is not ready yet. Complete the Stripe onboarding.');
  const stripeAccount = doc.stripeAccountId;
  const balance = await stripe.balance.retrieve({}, { stripeAccount });
  const available = balance.available.filter((entry) => entry.currency === 'eur').reduce((sum, entry) => sum + entry.amount, 0);
  if (available <= 0) throw badRequest('There is no available balance to withdraw');
  const payout = await stripe.payouts.create(
    { amount: available, currency: 'eur', description: 'Belwork earnings withdrawal' },
    { stripeAccount, idempotencyKey: `withdraw:${stripeAccount}:${requestKey}` },
  );
  return {
    amount: toEuros(payout.amount),
    currency: 'EUR',
    payoutId: payout.id,
    status: payout.status,
    arrivalDate: new Date(payout.arrival_date * 1000),
  };
}

// ---------- Admin payout history ----------

export async function listAllPayouts(options: { page: number; limit: number; status?: string; search?: string }) {
  const filter: Record<string, unknown> = {};
  if (options.status) filter.status = options.status;
  if (options.search) {
    const regex = new RegExp(escapeRegex(options.search), 'i');
    const jobs = await JobModel.find({ code: regex }).select('_id').limit(50).lean();
    filter.$or = [
      { recipientName: regex },
      { stripeTransferId: regex },
      { stripeAccountId: regex },
      ...(jobs.length ? [{ jobId: { $in: jobs.map((job) => job._id) } }] : []),
    ];
  }
  const [docs, total] = await Promise.all([
    PayoutModel.find(filter)
      .sort({ createdAt: -1 })
      .skip((options.page - 1) * options.limit)
      .limit(options.limit),
    PayoutModel.countDocuments(filter),
  ]);
  const codes = await jobCodes(docs);
  return toPage(
    docs.map((doc) => toPublicPayout(doc, { jobCode: doc.jobId ? codes.get(String(doc.jobId)) : undefined })),
    options.page,
    options.limit,
    total,
  );
}

export async function retryPayout(payoutId: string) {
  const payout = await PayoutModel.findById(payoutId);
  if (!payout) throw notFound('Payout not found');
  if (payout.status !== 'failed') throw conflict('Only failed payouts can be retried');
  payout.status = 'pending';
  await payout.save();
  await enqueuePayout(payout.id as string, true);
  const codes = await jobCodes([payout]);
  return toPublicPayout(payout, { jobCode: payout.jobId ? codes.get(String(payout.jobId)) : undefined });
}

/** Re-queues failed payouts of a recipient that failed because onboarding was incomplete. */
export async function requeueOnboardingPayouts(recipientType: RecipientType, recipientId: string): Promise<number> {
  const payouts = await PayoutModel.find({
    recipientType,
    recipientId: new Types.ObjectId(recipientId),
    status: 'failed',
    failureReason: /onboarding/i,
  });
  for (const payout of payouts) {
    payout.status = 'pending';
    await payout.save();
    await enqueuePayout(payout.id as string, true);
  }
  return payouts.length;
}
