import { z } from 'zod';
import { JobStatus } from '../../models/job.model.js';
import { isValidKey } from '../../infra/storage/storage.js';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

const statuses = Object.values(JobStatus) as string[];

/** `?status=IN_PROGRESS,ASSIGNED` (comma list, case-insensitive). */
const statusList = z
  .string()
  .trim()
  .optional()
  .transform((value) => (value ? value.split(',').map((item) => item.trim().toUpperCase()).filter(Boolean) : undefined))
  .refine((list) => !list || list.every((item) => statuses.includes(item)), { message: 'Invalid status filter' });

export const jobsQuery = paginationQuery.extend({ status: statusList });
export type JobsQuery = z.infer<typeof jobsQuery>;

export const adminJobsQuery = paginationQuery.extend({
  status: statusList,
  providerType: z.enum(['technician', 'company']).optional(),
  providerId: objectIdSchema.optional(),
  customerId: objectIdSchema.optional(),
});
export type AdminJobsQuery = z.infer<typeof adminJobsQuery>;

export const assignBody = z.object({
  employeeId: objectIdSchema,
  scheduledFor: z.coerce.date().optional(),
});
export type AssignBody = z.infer<typeof assignBody>;

export const evidenceBody = z.object({
  note: z.string().trim().max(2000).optional(),
  summary: z.string().trim().max(2000).optional(),
  photoKeys: z
    .array(z.string().refine((key) => isValidKey(key), { message: 'Invalid photo key' }))
    .max(20)
    .default([]),
});
export type EvidenceBody = z.infer<typeof evidenceBody>;

export const revisionBody = z.object({ text: z.string().trim().min(1).max(2000) });
export type RevisionBody = z.infer<typeof revisionBody>;

export const validateBody = z.object({ note: z.string().trim().max(500).optional() });
export type ValidateBody = z.infer<typeof validateBody>;

export const disputeBody = z.object({ reason: z.string().trim().min(3).max(2000) });
export type DisputeBody = z.infer<typeof disputeBody>;

export const resolveBody = z.object({
  resolution: z.enum(['release', 'refund']),
  note: z.string().trim().max(1000).optional(),
});
export type ResolveBody = z.infer<typeof resolveBody>;
