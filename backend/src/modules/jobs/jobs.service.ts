import { Types } from 'mongoose';
import { logger } from '../../config/logger.js';
import { stripe, stripeConfigured } from '../../infra/payment/stripe.js';
import { enqueuePayout } from '../../infra/queue/queues.js';
import { getSignedUrl } from '../../infra/storage/storage.js';
import { AssetModel } from '../../models/asset.model.js';
import { CompanyModel } from '../../models/company.model.js';
import { accounts, PayoutModel, recordLedger } from '../../models/finance.model.js';
import { JobModel, JobStatus, type JobDocument } from '../../models/job.model.js';
import { ProviderType } from '../../models/shared.js';
import { TechnicianProfileModel } from '../../models/technicianProfile.model.js';
import { UserModel } from '../../models/user.model.js';
import { badRequest, conflict, forbidden, notFound } from '../../shared/errors.js';
import { escapeRegex, paginate } from '../../shared/http.js';
import { inTransaction } from '../../shared/utils/transaction.js';
import { Role, UserStatus, type AuthUser } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { STRIPE_NOT_CONFIGURED } from '../payments/stripeCustomer.js';
import { resolveRecipient } from '../payments/payout.service.js';
import { actsFor } from '../providers/provider.service.js';
import { getSetting } from '../settings/platformSettings.js';
import { generateInvoice } from './invoice.service.js';
import { toPublicJob } from './job.presenter.js';
import { amountsOf } from './amounts.js';
import type { AdminJobsQuery, AssignBody, EvidenceBody, JobsQuery } from './jobs.schemas.js';
import { cancelJobPayment, startJobPayment } from './payment.service.js';
import { announceJob, transitionJob } from './stateMachine.js';

// ---------- Access ----------

export async function loadJob(jobId: string): Promise<JobDocument> {
  if (!Types.ObjectId.isValid(jobId)) throw notFound('Job not found');
  const job = await JobModel.findById(jobId);
  if (!job) throw notFound('Job not found');
  return job;
}

export const isJobCustomer = (user: AuthUser, job: JobDocument) => user.role === Role.Customer && String(job.customerId) === user.id;

/** Provider side: the technician, the company admin, or the employee assigned to this job. */
export function isJobProvider(user: AuthUser, job: JobDocument): boolean {
  if (!actsFor(user, job.provider)) return false;
  if (user.role === Role.Employee) return String(job.assignedEmployeeId ?? '') === user.id;
  return user.role === Role.Technician || user.role === Role.CompanyAdmin;
}

export function canViewJob(user: AuthUser, job: JobDocument): boolean {
  return user.role === Role.Admin || isJobCustomer(user, job) || isJobProvider(user, job);
}

/** Loads a job the user takes part in (404 when it isn't theirs). */
async function loadJobFor(user: AuthUser, jobId: string): Promise<JobDocument> {
  const job = await loadJob(jobId);
  if (!canViewJob(user, job)) throw notFound('Job not found');
  return job;
}

async function loadCustomerJob(user: AuthUser, jobId: string): Promise<JobDocument> {
  const job = await loadJobFor(user, jobId);
  if (!isJobCustomer(user, job)) throw forbidden('Only the customer can do this');
  return job;
}

async function loadProviderJob(user: AuthUser, jobId: string): Promise<JobDocument> {
  const job = await loadJobFor(user, jobId);
  if (!isJobProvider(user, job)) throw forbidden('Only the provider can do this');
  return job;
}

// ---------- Reads ----------

function scopeFilter(user: AuthUser): Record<string, unknown> {
  switch (user.role) {
    case Role.Customer:
      return { customerId: new Types.ObjectId(user.id) };
    case Role.Technician:
      return { 'provider.type': ProviderType.Technician, 'provider.id': new Types.ObjectId(user.id) };
    case Role.CompanyAdmin:
      if (!user.companyId) throw forbidden('No company is linked to this account');
      return { 'provider.type': ProviderType.Company, 'provider.id': new Types.ObjectId(user.companyId) };
    case Role.Employee:
      return { assignedEmployeeId: new Types.ObjectId(user.id) };
    case Role.Admin:
      return {};
    default:
      throw forbidden();
  }
}

export async function listJobs(user: AuthUser, options: JobsQuery) {
  const filter: Record<string, unknown> = scopeFilter(user);
  if (options.status?.length) filter.status = { $in: options.status };
  if (options.search) {
    const regex = new RegExp(escapeRegex(options.search), 'i');
    filter.$or = [{ code: regex }, { title: regex }];
  }
  return paginate<JobDocument, Awaited<ReturnType<typeof toPublicJob>>>(
    JobModel,
    filter,
    { page: options.page, limit: options.limit, sort: { updatedAt: -1 } },
    (job) => toPublicJob(job, user),
  );
}

export async function adminListJobs(admin: AuthUser, options: AdminJobsQuery) {
  const filter: Record<string, unknown> = {};
  if (options.status?.length) filter.status = { $in: options.status };
  if (options.providerType) filter['provider.type'] = options.providerType;
  if (options.providerId) filter['provider.id'] = new Types.ObjectId(options.providerId);
  if (options.customerId) filter.customerId = new Types.ObjectId(options.customerId);
  if (options.search) {
    const regex = new RegExp(escapeRegex(options.search), 'i');
    filter.$or = [{ code: regex }, { title: regex }];
  }
  return paginate<JobDocument, Awaited<ReturnType<typeof toPublicJob>>>(
    JobModel,
    filter,
    { page: options.page, limit: options.limit, sort: { createdAt: -1 } },
    (job) => toPublicJob(job, admin),
  );
}

export async function getJob(user: AuthUser, jobId: string) {
  return toPublicJob(await loadJobFor(user, jobId), user);
}

// ---------- Payment ----------

export async function startPayment(user: AuthUser, jobId: string) {
  const job = await loadCustomerJob(user, jobId);
  if (job.status !== JobStatus.AwaitingPayment) throw conflict('This job is not awaiting payment');
  return startJobPayment(job);
}

export async function cancelJob(user: AuthUser, jobId: string) {
  const job = await loadCustomerJob(user, jobId);
  if (job.status !== JobStatus.AwaitingPayment) throw conflict('Only jobs awaiting payment can be cancelled');
  await transitionJob(job, JobStatus.Cancelled, user.id, 'Cancelled by customer');
  await cancelJobPayment(job);
  if (job.assetId) {
    await AssetModel.updateOne({ _id: job.assetId, status: 'in_progress' }, { $set: { status: 'open' } }).catch(() => undefined);
  }
  await announceJob(job, JobStatus.Cancelled);
  return toPublicJob(job, user);
}

// ---------- Work ----------

export async function assignJob(user: AuthUser, jobId: string, body: AssignBody) {
  const job = await loadJob(jobId);
  if (user.role !== Role.CompanyAdmin || !actsFor(user, job.provider) || job.provider.type !== ProviderType.Company) {
    throw notFound('Job not found');
  }
  if (job.status !== JobStatus.EscrowFunded && job.status !== JobStatus.Assigned) {
    throw conflict('Only funded jobs can be assigned');
  }
  const employee = await UserModel.findOne({
    _id: body.employeeId,
    role: Role.Employee,
    companyId: job.provider.id,
    status: UserStatus.Active,
    deletedAt: null,
  });
  if (!employee) throw badRequest('The employee must be an active member of your company');
  job.assignedEmployeeId = employee._id;
  if (body.scheduledFor) job.scheduledFor = body.scheduledFor;
  await transitionJob(job, JobStatus.Assigned, user.id, `Assigned to ${employee.name}`);
  await notifyUsers([employee.id as string], {
    type: 'job.assigned_to_you',
    title: 'New job assigned',
    body: `You were assigned to ${job.code}: ${job.title}.`,
    data: { jobId: job.id as string },
  });
  await announceJob(job, JobStatus.Assigned);
  return toPublicJob(job, user);
}

export async function startJob(user: AuthUser, jobId: string) {
  const job = await loadProviderJob(user, jobId);
  if (job.status !== JobStatus.EscrowFunded && job.status !== JobStatus.Assigned) {
    throw conflict('The job can only be started once the payment is secured');
  }
  await transitionJob(job, JobStatus.InProgress, user.id);
  await announceJob(job, JobStatus.InProgress);
  return toPublicJob(job, user);
}

export async function submitEvidence(user: AuthUser, jobId: string, body: EvidenceBody) {
  const job = await loadProviderJob(user, jobId);
  if (job.status !== JobStatus.InProgress) throw conflict('Evidence can only be submitted while the job is in progress');
  job.evidence.push({ note: body.note, summary: body.summary, photoKeys: body.photoKeys, submittedBy: new Types.ObjectId(user.id), submittedAt: new Date() });
  await transitionJob(job, JobStatus.EvidenceSubmitted, user.id);
  await announceJob(job, JobStatus.EvidenceSubmitted);
  return toPublicJob(job, user);
}

export async function requestRevision(user: AuthUser, jobId: string, text: string) {
  const job = await loadCustomerJob(user, jobId);
  if (job.status !== JobStatus.EvidenceSubmitted) throw conflict('A revision can only be requested after evidence is submitted');
  const maxRevisions = await getSetting('escrow.maxRevisions');
  if (job.revisions.length >= maxRevisions) {
    throw conflict(`The maximum of ${maxRevisions} revisions was reached. Open a dispute if the work is still not right.`);
  }
  job.revisions.push({ text, at: new Date() });
  await transitionJob(job, JobStatus.InProgress, user.id, 'Revision requested');
  await announceJob(job, JobStatus.InProgress, { revision: true });
  return toPublicJob(job, user);
}

/**
 * Releases the escrow: in one transaction the job becomes COMPLETED, the ledger records
 * escrow→provider and escrow→commission, the Payout is created and the provider's
 * completedJobs is incremented. After commit the payout is queued and the job announced.
 */
export async function completeJob(
  job: JobDocument,
  byUserId: string | null,
  note?: string,
  options?: { disputeResolvedBy?: string },
): Promise<JobDocument> {
  const recipient = await resolveRecipient({ type: job.provider.type, id: job.provider.id });
  const result = await inTransaction(async (session) => {
    const current = await JobModel.findById(job._id).session(session);
    if (!current) throw notFound('Job not found');
    if (options?.disputeResolvedBy) {
      current.set('dispute.resolution', 'released');
      current.set('dispute.resolvedBy', new Types.ObjectId(options.disputeResolvedBy));
      current.set('dispute.resolvedAt', new Date());
    }
    await transitionJob(current, JobStatus.Completed, byUserId, note, session);

    const jobId = current.id as string;
    const providerType = current.provider.type;
    const providerId = String(current.provider.id);
    await recordLedger(
      {
        type: 'escrow_release',
        jobId,
        debitAccount: accounts.escrow,
        creditAccount: accounts.provider(providerType, providerId),
        amountCents: amountsOf(current).providerAmountCents,
        idempotencyKey: `escrow_release:${jobId}`,
      },
      session,
    );
    await recordLedger(
      {
        type: 'commission',
        jobId,
        debitAccount: accounts.escrow,
        creditAccount: accounts.commission,
        amountCents: amountsOf(current).commissionCents,
        idempotencyKey: `commission:${jobId}`,
      },
      session,
    );

    let payoutId = (await PayoutModel.findOne({ jobId: current._id }).select('_id').session(session))?._id;
    if (!payoutId) {
      const [createdPayout] = await PayoutModel.create(
        [
          {
            recipientType: providerType,
            recipientId: current.provider.id,
            recipientName: recipient.name,
            jobId: current._id,
            amountCents: amountsOf(current).providerAmountCents,
            currency: amountsOf(current).currency ?? 'eur',
            stripeAccountId: recipient.stripeAccountId,
            status: 'pending',
          },
        ],
        { session },
      );
      payoutId = createdPayout?._id;
      if (providerType === ProviderType.Company) {
        await CompanyModel.updateOne({ _id: providerId }, { $inc: { completedJobs: 1 } }, { session });
      } else {
        await TechnicianProfileModel.updateOne({ userId: providerId }, { $inc: { completedJobs: 1 } }, { session });
      }
    }
    if (payoutId) {
      current.payoutId = payoutId;
      await current.save({ session });
    }
    return { job: current, payoutId: payoutId ? String(payoutId) : undefined };
  });

  if (result.payoutId) {
    await enqueuePayout(result.payoutId).catch((error: unknown) => logger.error({ err: error, jobId: job.id }, 'Payout enqueue failed'));
  }
  await announceJob(result.job, JobStatus.Completed);
  return result.job;
}

export async function validateJob(user: AuthUser, jobId: string, note?: string) {
  const job = await loadCustomerJob(user, jobId);
  if (job.status !== JobStatus.EvidenceSubmitted) throw conflict('The job can only be validated after evidence is submitted');
  const completed = await completeJob(job, user.id, note ?? 'Validated by customer');
  return toPublicJob(completed, user);
}

// ---------- Disputes ----------

const DISPUTABLE = new Set<string>([JobStatus.EscrowFunded, JobStatus.Assigned, JobStatus.InProgress, JobStatus.EvidenceSubmitted]);

export async function openDispute(user: AuthUser, jobId: string, reason: string) {
  const job = await loadJobFor(user, jobId);
  if (!isJobCustomer(user, job) && !isJobProvider(user, job)) throw forbidden('Only the parties of the job can open a dispute');
  if (!DISPUTABLE.has(job.status)) throw conflict('A dispute cannot be opened in the current job status');
  job.set('dispute', { reason, openedBy: new Types.ObjectId(user.id), openedAt: new Date() });
  await transitionJob(job, JobStatus.Disputed, user.id, reason.slice(0, 200));
  await announceJob(job, JobStatus.Disputed);
  const admins = await UserModel.find({ role: Role.Admin, status: UserStatus.Active, deletedAt: null }).select('_id').lean();
  await notifyUsers(
    admins.map((admin) => String(admin._id)),
    { type: 'job.dispute_opened', title: 'Dispute opened', body: `A dispute was opened on ${job.code}.`, data: { jobId: job.id as string } },
  );
  return toPublicJob(job, user);
}

/** Moves the escrow back to the customer: Stripe refund + ledger + REFUNDED. */
export async function refundJob(job: JobDocument, byUserId: string | null, note?: string): Promise<JobDocument> {
  if (job.status !== JobStatus.Disputed && job.status !== JobStatus.EscrowFunded) {
    throw conflict('Only disputed or funded jobs can be refunded');
  }
  const paymentIntentId = job.escrow?.paymentIntentId;
  if (!paymentIntentId) throw conflict('This job has no payment to refund');
  if (!stripeConfigured) throw badRequest(STRIPE_NOT_CONFIGURED);
  const jobId = job.id as string;
  const refund = await stripe.refunds.create(
    { payment_intent: paymentIntentId, metadata: { jobId }, reason: 'requested_by_customer' },
    { idempotencyKey: `refund:${jobId}` },
  );
  return applyRefund(job, { refundId: refund.id, by: byUserId, note, resolvedByAdmin: Boolean(byUserId) });
}

/** Ledger + REFUNDED in one transaction; safe to call twice (webhook and admin action). */
export async function applyRefund(
  job: JobDocument,
  input: { refundId?: string; by: string | null; note?: string; resolvedByAdmin?: boolean },
): Promise<JobDocument> {
  const updated = await inTransaction(async (session) => {
    const current = await JobModel.findById(job._id).session(session);
    if (!current) throw notFound('Job not found');
    if (current.status === JobStatus.Refunded) return null;
    if (input.refundId) current.set('escrow.refundId', input.refundId);
    if (current.dispute?.openedAt) {
      current.set('dispute.resolution', 'refunded');
      current.set('dispute.resolvedAt', new Date());
      if (input.resolvedByAdmin && input.by) current.set('dispute.resolvedBy', new Types.ObjectId(input.by));
    }
    await transitionJob(current, JobStatus.Refunded, input.by, input.note ?? 'Refunded', session);
    await recordLedger(
      {
        type: 'refund',
        jobId: current.id as string,
        debitAccount: accounts.escrow,
        creditAccount: accounts.customer(String(current.customerId)),
        amountCents: amountsOf(current).totalCents,
        stripeRef: input.refundId,
        idempotencyKey: `refund:${current.id as string}`,
      },
      session,
    );
    return current;
  });
  if (!updated) return (await JobModel.findById(job._id)) ?? job;
  await announceJob(updated, JobStatus.Refunded);
  return updated;
}

export async function resolveDispute(admin: AuthUser, jobId: string, resolution: 'release' | 'refund', note?: string) {
  const job = await loadJob(jobId);
  if (resolution === 'release') {
    if (job.status !== JobStatus.Disputed) throw conflict('Only disputed jobs can be released by an admin');
    const completed = await completeJob(job, admin.id, note ?? 'Released by admin', { disputeResolvedBy: admin.id });
    return toPublicJob(completed, admin);
  }
  const refunded = await refundJob(job, admin.id, note ?? 'Refunded by admin');
  return toPublicJob(refunded, admin);
}

// ---------- Invoice ----------

const INVOICE_URL_TTL = 7 * 24 * 3600;

export async function getInvoice(user: AuthUser, jobId: string) {
  let job = await loadJobFor(user, jobId);
  if (!job.invoice?.key) {
    if (job.status !== JobStatus.Completed && job.status !== JobStatus.PaidOut) throw notFound('The invoice is available once the job is completed');
    await generateInvoice(job.id as string);
    job = await loadJob(jobId);
  }
  if (!job.invoice?.key || !job.invoice.number) throw notFound('Invoice not found');
  return {
    number: job.invoice.number,
    url: getSignedUrl(job.invoice.key, INVOICE_URL_TTL),
    issuedAt: job.invoice.issuedAt ?? undefined,
  };
}
