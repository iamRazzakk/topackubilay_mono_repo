import { BadgeCheck, Briefcase, Users, Wallet } from 'lucide-react'

import Alert from '@/core/components/Alert'
import StatCard from '@/core/components/StatCard'
import { getErrorMessage } from '@/core/api/apiError'
import { formatCurrency, formatNumber } from '@/core/utils/format'

import { useDashboardStats } from '../hooks/useDashboardStats'

export default function StatsGrid() {
  const { data: stats, isLoading, error } = useDashboardStats()

  if (error) return <Alert tone="danger">{getErrorMessage(error)}</Alert>

  return (
    <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
      <StatCard
        label="Total users"
        icon={<Users className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatNumber(stats?.users.total)}
        hint={stats && `${formatNumber(stats.users.customers)} customers · ${formatNumber(stats.users.technicians)} technicians · ${formatNumber(stats.users.companies)} companies`}
      />
      <StatCard
        label="Held in escrow"
        icon={<Wallet className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatCurrency(stats?.escrow.total, stats?.escrow.currency)}
        hint={stats && `Card ${formatCurrency(stats.escrow.stripe)} · Bancontact ${formatCurrency(stats.escrow.bancontact)}`}
      />
      <StatCard
        label="Pending verifications"
        icon={<BadgeCheck className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatNumber(stats?.pendingVerifications.total)}
        hint={stats && `${formatNumber(stats.pendingVerifications.technicians)} technicians · ${formatNumber(stats.pendingVerifications.companies)} companies`}
      />
      <StatCard
        label="Platform revenue"
        icon={<Briefcase className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatCurrency(stats?.revenue.total, stats?.revenue.currency)}
        hint={stats && `${formatNumber(stats.jobs.total)} jobs · commission ${formatCurrency(stats.revenue.commission)}`}
      />
    </div>
  )
}
