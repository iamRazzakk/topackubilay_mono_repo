import { getSignedUrl } from '../../infra/storage/storage.js';
import { JobStatus, type JobDocument } from '../../models/job.model.js';
import { toEuros } from '../../shared/utils/money.js';
import type { AuthUser } from '../auth/auth.types.js';
import { actsFor, providerSummary, userName } from '../providers/provider.service.js';

const FUNDED = new Set<string>([
  JobStatus.EscrowFunded,
  JobStatus.Assigned,
  JobStatus.InProgress,
  JobStatus.EvidenceSubmitted,
  JobStatus.Completed,
  JobStatus.PaidOut,
  JobStatus.Disputed,
  JobStatus.Refunded,
]);
const DONE = new Set<string>([JobStatus.Completed, JobStatus.PaidOut]);

/** Public job shape used by the app and dashboard (see App/test/fixtures/job_*.json). */
export async function toPublicJob(job: JobDocument, viewer?: AuthUser) {
  const [contractor, customerName, employeeName] = await Promise.all([
    providerSummary(job.provider),
    userName(job.customerId),
    job.assignedEmployeeId ? userName(job.assignedEmployeeId) : Promise.resolve(''),
  ]);
  const status = job.status as string;
  const amounts = job.amounts ?? { subtotalCents: 0, vatCents: 0, totalCents: 0, commissionCents: 0, providerAmountCents: 0, currency: 'eur' };
  const funded = FUNDED.has(status) || Boolean(job.escrow?.fundedAt);
  const taskDone = Boolean(job.evidenceSubmittedAt) || status === JobStatus.EvidenceSubmitted || DONE.has(status);
  const isCustomer = viewer ? viewer.id === String(job.customerId) : false;
  const isProvider = viewer ? actsFor(viewer, job.provider) : false;
  const canReview = DONE.has(status) && ((isCustomer && !job.reviewedByCustomer) || (isProvider && !job.reviewedByProvider));

  return {
    id: job.id as string,
    code: job.code,
    title: job.title,
    category: job.category ?? undefined,
    description: job.description ?? undefined,
    address: job.address ?? undefined,
    scheduledFor: job.scheduledFor ?? undefined,
    status,
    contractor: { type: contractor.type, id: contractor.id, name: contractor.name },
    customer: { id: String(job.customerId), name: customerName },
    assignedEmployee: job.assignedEmployeeId ? { id: String(job.assignedEmployeeId), name: employeeName } : undefined,
    amount: toEuros(amounts.totalCents),
    amounts: {
      subtotal: toEuros(amounts.subtotalCents),
      vat: toEuros(amounts.vatCents),
      total: toEuros(amounts.totalCents),
      currency: (amounts.currency ?? 'eur').toUpperCase(),
      ...(viewer && (isProvider || viewer.role === 'admin')
        ? { commission: toEuros(amounts.commissionCents), providerAmount: toEuros(amounts.providerAmountCents) }
        : {}),
    },
    tracker: [
      { key: 'quotation_approved', title: 'Quotation Approved & Signed', isCompleted: true },
      { key: 'deposit_paid', title: 'Deposit Paid to Mobile Escrow', isCompleted: funded },
      { key: 'task_done', title: 'Task done', isCompleted: taskDone },
      { key: 'evidence', title: 'Evidence', isCompleted: job.evidence.length > 0 },
      { key: 'release_validation', title: 'Customer Release Validation', isCompleted: DONE.has(status) },
    ],
    evidence: job.evidence.map((item) => ({
      id: String(item._id),
      note: item.note ?? undefined,
      summary: item.summary ?? undefined,
      photos: item.photoKeys.map((key) => getSignedUrl(key, 3600)),
      submittedAt: item.submittedAt,
    })),
    revisions: job.revisions.map((revision) => ({ text: revision.text, at: revision.at })),
    dispute: job.dispute?.openedAt
      ? {
          reason: job.dispute.reason ?? undefined,
          openedAt: job.dispute.openedAt,
          resolution: job.dispute.resolution ?? undefined,
          resolvedAt: job.dispute.resolvedAt ?? undefined,
        }
      : undefined,
    quotationId: String(job.quotationId),
    conversationId: job.conversationId ? String(job.conversationId) : undefined,
    assetId: job.assetId ? String(job.assetId) : undefined,
    paymentMethod: job.escrow?.paymentMethod ?? undefined,
    startedAt: job.startedAt ?? undefined,
    evidenceSubmittedAt: job.evidenceSubmittedAt ?? undefined,
    completedAt: job.completedAt ?? undefined,
    invoiceAvailable: Boolean(job.invoice?.key),
    canReview,
    createdAt: job.createdAt,
    updatedAt: job.updatedAt,
  };
}

export type PublicJob = Awaited<ReturnType<typeof toPublicJob>>;
