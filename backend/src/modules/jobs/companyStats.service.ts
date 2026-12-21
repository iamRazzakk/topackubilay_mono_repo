import { Types } from 'mongoose';
import { CompanyModel } from '../../models/company.model.js';
import { PayoutModel } from '../../models/finance.model.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import { ProviderType } from '../../models/shared.js';
import { UserModel } from '../../models/user.model.js';
import { notFound } from '../../shared/errors.js';
import { toEuros } from '../../shared/utils/money.js';
import { Role, UserStatus } from '../auth/auth.types.js';

const ACTIVE: string[] = [JobStatus.EscrowFunded, JobStatus.Assigned, JobStatus.InProgress, JobStatus.EvidenceSubmitted, JobStatus.Disputed];
const QUEUED: string[] = [JobStatus.EscrowFunded, JobStatus.Assigned];
const DONE: JobStatus[] = [JobStatus.Completed, JobStatus.PaidOut];

/** Company dashboard overview numbers (company admin). */
export async function companyStats(companyId: string) {
  const company = await CompanyModel.findById(companyId).select('rating completedJobs').lean();
  if (!company) throw notFound('Company not found');
  const providerId = new Types.ObjectId(companyId);
  const providerMatch = { 'provider.type': ProviderType.Company, 'provider.id': providerId };
  const now = new Date();
  const monthStart = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), 1));

  const [byStatus, completedThisMonth, payouts, employees, activeEmployees] = await Promise.all([
    JobModel.aggregate<{ _id: string; count: number; providerCents: number }>([
      { $match: providerMatch },
      { $group: { _id: '$status', count: { $sum: 1 }, providerCents: { $sum: '$amounts.providerAmountCents' } } },
    ]),
    JobModel.countDocuments({ ...providerMatch, status: { $in: DONE }, completedAt: { $gte: monthStart } }),
    PayoutModel.aggregate<{ _id: string; amount: number }>([
      { $match: { recipientType: 'company', recipientId: providerId } },
      { $group: { _id: '$status', amount: { $sum: '$amountCents' } } },
    ]),
    UserModel.countDocuments({ companyId: providerId, role: Role.Employee, deletedAt: null }),
    UserModel.countDocuments({ companyId: providerId, role: Role.Employee, status: UserStatus.Active, deletedAt: null }),
  ]);

  const jobsByStatus = Object.fromEntries(Object.values(JobStatus).map((status) => [status, 0])) as Record<string, number>;
  let totalJobs = 0;
  let earnedCents = 0;
  let escrowCents = 0;
  for (const row of byStatus) {
    jobsByStatus[row._id] = row.count;
    totalJobs += row.count;
    if ((DONE as string[]).includes(row._id)) earnedCents += row.providerCents;
    if (ACTIVE.includes(row._id)) escrowCents += row.providerCents;
  }
  const count = (statuses: string[]) => statuses.reduce((sum, status) => sum + (jobsByStatus[status] ?? 0), 0);
  const paidCents = payouts.find((row) => row._id === 'paid')?.amount ?? 0;

  return {
    employees,
    activeEmployees,
    projectsInQueue: count(QUEUED),
    activeJobs: count(ACTIVE),
    completedThisMonth,
    completedJobs: count(DONE),
    totalJobs,
    jobsByStatus,
    earnings: {
      total: toEuros(earnedCents),
      paid: toEuros(paidCents),
      pending: toEuros(Math.max(0, earnedCents - paidCents)),
      inEscrow: toEuros(escrowCents),
      currency: 'EUR',
    },
    rating: { average: company.rating?.average ?? 0, count: company.rating?.count ?? 0 },
  };
}
