import { CompanyModel } from '../../models/company.model.js';
import { LedgerEntryModel } from '../../models/finance.model.js';
import { JobModel } from '../../models/job.model.js';
import { DailyStatModel } from '../../models/notification.model.js';
import { UserModel } from '../../models/user.model.js';
import { Role } from '../auth/auth.types.js';

const DAY_MS = 24 * 3600 * 1000;

async function ledgerSums(start: Date, end: Date): Promise<Record<string, number>> {
  const rows = await LedgerEntryModel.aggregate<{ _id: string; total: number }>([
    { $match: { type: { $in: ['commission', 'subscription', 'escrow_fund'] }, createdAt: { $gte: start, $lt: end } } },
    { $group: { _id: '$type', total: { $sum: '$amountCents' } } },
  ]);
  return Object.fromEntries(rows.map((row) => [row._id, row.total]));
}

/** Recomputes one UTC day from source collections (idempotent upsert). */
async function rollupDay(start: Date): Promise<void> {
  const end = new Date(start.getTime() + DAY_MS);
  const createdIn = { createdAt: { $gte: start, $lt: end } };
  const [newCustomers, newTechnicians, newCompanies, completedJobs, sums] = await Promise.all([
    UserModel.countDocuments({ ...createdIn, role: Role.Customer }),
    UserModel.countDocuments({ ...createdIn, role: Role.Technician }),
    CompanyModel.countDocuments(createdIn),
    JobModel.countDocuments({ completedAt: { $gte: start, $lt: end } }),
    ledgerSums(start, end),
  ]);
  await DailyStatModel.updateOne(
    { date: start.toISOString().slice(0, 10) },
    {
      $set: {
        newCustomers,
        newTechnicians,
        newCompanies,
        completedJobs,
        commissionCents: sums.commission ?? 0,
        subscriptionCents: sums.subscription ?? 0,
        escrowFundedCents: sums.escrow_fund ?? 0,
      },
    },
    { upsert: true },
  );
}

/** Called by the scheduled worker: refreshes today's and yesterday's daily_stats rows. */
export async function runDailyStatsRollup(): Promise<void> {
  const now = new Date();
  const today = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate()));
  const yesterday = new Date(today.getTime() - DAY_MS);
  await rollupDay(yesterday);
  await rollupDay(today);
}
