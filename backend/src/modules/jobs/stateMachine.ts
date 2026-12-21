import type { ClientSession, Types } from 'mongoose';
import { logger } from '../../config/logger.js';
import { emitToCompany, emitToUsers } from '../../infra/realtime/emitter.js';
import { JobStatus, type JobDocument } from '../../models/job.model.js';
import { ProviderType } from '../../models/shared.js';
import { conflict } from '../../shared/errors.js';
import { notifyUsers } from '../notifications/notify.js';
import { providerUserIds } from '../providers/provider.service.js';
import { toPublicJob } from './job.presenter.js';

/** Every allowed job status change. Anything else is a 409. */
export const allowedTransitions: Record<JobStatus, JobStatus[]> = {
  [JobStatus.AwaitingPayment]: [JobStatus.EscrowFunded, JobStatus.Cancelled],
  [JobStatus.EscrowFunded]: [JobStatus.Assigned, JobStatus.InProgress, JobStatus.Disputed, JobStatus.Refunded],
  [JobStatus.Assigned]: [JobStatus.Assigned, JobStatus.InProgress, JobStatus.Disputed],
  [JobStatus.InProgress]: [JobStatus.EvidenceSubmitted, JobStatus.Disputed],
  [JobStatus.EvidenceSubmitted]: [JobStatus.InProgress, JobStatus.Completed, JobStatus.Disputed],
  [JobStatus.Completed]: [JobStatus.PaidOut],
  [JobStatus.Disputed]: [JobStatus.Completed, JobStatus.Refunded],
  [JobStatus.PaidOut]: [],
  [JobStatus.Refunded]: [],
  [JobStatus.Cancelled]: [],
};

export function canTransition(from: JobStatus, to: JobStatus): boolean {
  return allowedTransitions[from]?.includes(to) ?? false;
}

/**
 * Applies a transition (409 when not allowed), records history and timestamps, and saves.
 * Call inside a transaction when money moves at the same time; announce after commit.
 */
export async function transitionJob(
  job: JobDocument,
  to: JobStatus,
  by: Types.ObjectId | string | null,
  note?: string,
  session?: ClientSession,
): Promise<JobDocument> {
  const from = job.status as JobStatus;
  if (!canTransition(from, to)) throw conflict(`A job cannot go from ${from} to ${to}`);
  const now = new Date();
  job.status = to;
  job.statusHistory.push({ status: to, at: now, by: by ?? undefined, note });
  if (to === JobStatus.EscrowFunded && !job.escrow?.fundedAt) job.set('escrow.fundedAt', now);
  if (to === JobStatus.InProgress && !job.startedAt) job.startedAt = now;
  if (to === JobStatus.EvidenceSubmitted) job.evidenceSubmittedAt = now;
  if (to === JobStatus.Completed) {
    job.completedAt = now;
    job.set('escrow.releasedAt', now);
  }
  if (to === JobStatus.Refunded) job.set('escrow.refundedAt', now);
  await job.save({ session });
  return job;
}

const messages: Partial<Record<JobStatus, { title: string; body: (code: string) => string; to: 'customer' | 'provider' | 'both' }>> = {
  [JobStatus.EscrowFunded]: { title: 'Payment secured', body: (code) => `Payment for ${code} is held in escrow.`, to: 'both' },
  [JobStatus.Assigned]: { title: 'Technician assigned', body: (code) => `A technician was assigned to ${code}.`, to: 'customer' },
  [JobStatus.InProgress]: { title: 'Work started', body: (code) => `Work on ${code} is in progress.`, to: 'customer' },
  [JobStatus.EvidenceSubmitted]: {
    title: 'Work completed',
    body: (code) => `Review the evidence for ${code} and release the payment.`,
    to: 'customer',
  },
  [JobStatus.Completed]: { title: 'Job completed', body: (code) => `${code} is completed. Payment released.`, to: 'both' },
  [JobStatus.PaidOut]: { title: 'Payout sent', body: (code) => `The payout for ${code} was transferred.`, to: 'provider' },
  [JobStatus.Disputed]: { title: 'Dispute opened', body: (code) => `A dispute was opened on ${code}.`, to: 'both' },
  [JobStatus.Refunded]: { title: 'Payment refunded', body: (code) => `The payment for ${code} was refunded.`, to: 'both' },
  [JobStatus.Cancelled]: { title: 'Job cancelled', body: (code) => `${code} was cancelled.`, to: 'provider' },
};

/** Socket `job:updated` to every party + notifications. Call after the transaction commits. */
export async function announceJob(job: JobDocument, status: JobStatus, extra?: { revision?: boolean }): Promise<void> {
  try {
    const providerIds = await providerUserIds(job.provider);
    const customerId = String(job.customerId);
    const employeeId = job.assignedEmployeeId ? String(job.assignedEmployeeId) : undefined;
    const payload = await toPublicJob(job);
    emitToUsers([customerId, ...providerIds, ...(employeeId ? [employeeId] : [])], 'job:updated', payload);
    if (job.provider.type === ProviderType.Company) emitToCompany(String(job.provider.id), 'job:updated', payload);

    if (extra?.revision) {
      await notifyUsers([...providerIds, employeeId], {
        type: 'job.revision_requested',
        title: 'Revision requested',
        body: `The customer asked for changes on ${job.code}.`,
        data: { jobId: job.id },
      });
      return;
    }
    const message = messages[status];
    if (!message) return;
    const recipients =
      message.to === 'customer' ? [customerId] : message.to === 'provider' ? [...providerIds, employeeId] : [customerId, ...providerIds, employeeId];
    await notifyUsers(recipients, {
      type: `job.${status.toLowerCase()}`,
      title: message.title,
      body: message.body(job.code),
      data: { jobId: job.id, status },
    });
  } catch (error) {
    logger.warn({ err: error, jobId: job.id }, 'Job announce failed');
  }
}
