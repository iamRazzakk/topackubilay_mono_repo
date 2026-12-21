import { cached } from '../../infra/cache/cache.js';
import { CompanyModel } from '../../models/company.model.js';
import { LedgerEntryModel } from '../../models/finance.model.js';
import { JobModel, JobStatus } from '../../models/job.model.js';
import { DailyStatModel } from '../../models/notification.model.js';
import { UserModel } from '../../models/user.model.js';
import { toEuros } from '../../shared/utils/money.js';
import { Role, UserStatus } from '../auth/auth.types.js';
import type { RevenueQuery } from './dashboard.schemas.js';

async function ledgerSum(type: 'commission' | 'subscription'): Promise<number> {
  const [row] = await LedgerEntryModel.aggregate<{ total: number }>([
    { $match: { type } },
    { $group: { _id: null, total: { $sum: '$amountCents' } } },
  ]);
  return row?.total ?? 0;
}

/** Escrow currently held: funded, not yet released or refunded. */
async function escrowHeld(): Promise<{ total: number; stripe: number; bancontact: number }> {
  const rows = await JobModel.aggregate<{ _id: string | null; total: number }>([
    {
      $match: {
        'escrow.fundedAt': { $ne: null },
        'escrow.releasedAt': null,
        'escrow.refundedAt': null,
        status: { $nin: [JobStatus.PaidOut, JobStatus.Refunded, JobStatus.Cancelled] },
      },
    },
    { $group: { _id: '$escrow.paymentMethod', total: { $sum: '$amounts.totalCents' } } },
  ]);
  let total = 0;
  let bancontact = 0;
  for (const row of rows) {
    total += row.total;
    if (row._id === 'bancontact') bancontact += row.total;
  }
  return { total: toEuros(total), stripe: toEuros(total - bancontact), bancontact: toEuros(bancontact) };
}

async function computeStats() {
  const active = { deletedAt: null };
  const [customers, technicians, employees, companies, pendingTechnicians, pendingCompanies, jobRows, escrow, commission, subscriptions] =
    await Promise.all([
      UserModel.countDocuments({ ...active, role: Role.Customer }),
      UserModel.countDocuments({ ...active, role: Role.Technician }),
      UserModel.countDocuments({ ...active, role: Role.Employee }),
      CompanyModel.countDocuments(active),
      UserModel.countDocuments({ ...active, role: Role.Technician, status: UserStatus.Pending }),
      CompanyModel.countDocuments({ ...active, 'verification.status': 'pending' }),
      JobModel.aggregate<{ _id: string; count: number }>([{ $group: { _id: '$status', count: { $sum: 1 } } }]),
      escrowHeld(),
      ledgerSum('commission'),
      ledgerSum('subscription'),
    ]);

  const byStatus: Record<string, number> = Object.fromEntries(Object.values(JobStatus).map((status) => [status, 0]));
  let totalJobs = 0;
  for (const row of jobRows) {
    byStatus[row._id] = row.count;
    totalJobs += row.count;
  }

  return {
    users: { total: customers + technicians + companies, customers, technicians, companies, employees },
    totalUsers: customers + technicians + companies,
    pendingVerifications: { total: pendingTechnicians + pendingCompanies, technicians: pendingTechnicians, companies: pendingCompanies },
    escrow: { ...escrow, currency: 'EUR' },
    jobs: { total: totalJobs, byStatus },
    revenue: {
      commission: toEuros(commission),
      subscriptions: toEuros(subscriptions),
      total: toEuros(commission + subscriptions),
      currency: 'EUR',
    },
    generatedAt: new Date(),
  };
}

/** Overview numbers, cached 60 s. */
export function getDashboardStats() {
  return cached('dashboard:stats', 60, computeStats);
}

const DAY_MS = 24 * 3600 * 1000;
const WEEKDAYS = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
const MONTHS = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

export const utcDate = (date: Date) => date.toISOString().slice(0, 10);

interface Bucket {
  label: string;
  key: string;
  commission: number;
  subscriptions: number;
}

/**
 * Revenue series from daily_stats:
 * weekly → last 7 days (one bar per day), monthly → last 12 months, yearly → last 5 years.
 */
export async function getRevenueSeries(period: RevenueQuery['period']) {
  const now = new Date();
  const buckets: Bucket[] = [];
  let from: string;

  if (period === 'weekly') {
    for (let offset = 6; offset >= 0; offset -= 1) {
      const day = new Date(now.getTime() - offset * DAY_MS);
      buckets.push({ label: WEEKDAYS[day.getUTCDay()] ?? '', key: utcDate(day), commission: 0, subscriptions: 0 });
    }
    from = buckets[0]!.key;
  } else if (period === 'monthly') {
    for (let offset = 11; offset >= 0; offset -= 1) {
      const month = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth() - offset, 1));
      buckets.push({ label: MONTHS[month.getUTCMonth()] ?? '', key: utcDate(month).slice(0, 7), commission: 0, subscriptions: 0 });
    }
    from = `${buckets[0]!.key}-01`;
  } else {
    for (let offset = 4; offset >= 0; offset -= 1) {
      const year = String(now.getUTCFullYear() - offset);
      buckets.push({ label: year, key: year, commission: 0, subscriptions: 0 });
    }
    from = `${buckets[0]!.key}-01-01`;
  }

  const keyLength = period === 'weekly' ? 10 : period === 'monthly' ? 7 : 4;
  const index = new Map(buckets.map((bucket) => [bucket.key, bucket]));
  const rows = await DailyStatModel.find({ date: { $gte: from } }).select('date commissionCents subscriptionCents').lean();
  for (const row of rows) {
    const bucket = index.get(row.date.slice(0, keyLength));
    if (!bucket) continue;
    bucket.commission += row.commissionCents ?? 0;
    bucket.subscriptions += row.subscriptionCents ?? 0;
  }

  const series = buckets.map((bucket) => ({
    label: bucket.label,
    date: bucket.key,
    commission: toEuros(bucket.commission),
    subscriptions: toEuros(bucket.subscriptions),
    total: toEuros(bucket.commission + bucket.subscriptions),
  }));
  return series;
}
