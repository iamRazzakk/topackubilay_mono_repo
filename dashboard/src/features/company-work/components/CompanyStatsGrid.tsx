import { BriefcaseBusiness, CheckCircle2, Hourglass, Users, Wallet } from 'lucide-react'

import { formatCurrency, formatNumber } from '@/core/utils/format'

import type { CompanyStats } from '../types'
import CountCard from './CountCard'

export interface CompanyStatsGridProps {
  stats: CompanyStats | undefined
  isLoading?: boolean
}

export default function CompanyStatsGrid({ stats, isLoading }: CompanyStatsGridProps) {
  const loading = isLoading || !stats
  return (
    <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3 desk:grid-cols-5">
      <CountCard
        label="Employees"
        icon={<Users className="size-5" aria-hidden />}
        value={formatNumber(stats?.employees)}
        hint={stats && `${formatNumber(stats.activeEmployees)} active`}
        isLoading={loading}
      />
      <CountCard
        label="Projects in queue"
        icon={<Hourglass className="size-5" aria-hidden />}
        value={formatNumber(stats?.projectsInQueue)}
        hint="Paid, waiting to start"
        isLoading={loading}
      />
      <CountCard
        label="Active jobs"
        icon={<BriefcaseBusiness className="size-5" aria-hidden />}
        value={formatNumber(stats?.activeJobs)}
        hint={stats && `${formatNumber(stats.totalJobs)} jobs in total`}
        isLoading={loading}
      />
      <CountCard
        label="Completed this month"
        icon={<CheckCircle2 className="size-5" aria-hidden />}
        value={formatNumber(stats?.completedThisMonth)}
        hint={stats && `${formatNumber(stats.completedJobs)} completed overall`}
        isLoading={loading}
      />
      <CountCard
        label="Earnings"
        icon={<Wallet className="size-5" aria-hidden />}
        value={formatCurrency(stats?.earnings.total, stats?.earnings.currency)}
        hint={stats && `${formatCurrency(stats.earnings.pending, stats.earnings.currency)} pending payout`}
        isLoading={loading}
      />
    </div>
  )
}
