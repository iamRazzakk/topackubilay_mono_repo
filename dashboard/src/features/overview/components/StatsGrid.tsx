import { BadgeCheck, Briefcase, Users, Wallet } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import Alert from '@/core/components/Alert'
import StatCard from '@/core/components/StatCard'
import { getErrorMessage } from '@/core/api/apiError'
import { formatCurrency, formatNumber } from '@/core/utils/format'

import { useDashboardStats } from '../hooks/useDashboardStats'

export default function StatsGrid() {
  const { t } = useTranslation('overview')
  const countLabel = (key: string, count: number) => t(key, { count, value: formatNumber(count) })
  const { data: stats, isLoading, error } = useDashboardStats()

  if (error) return <Alert tone="danger">{getErrorMessage(error)}</Alert>

  return (
    <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
      <StatCard
        label={t('stats.totalUsers')}
        icon={<Users className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatNumber(stats?.users.total)}
        hint={
          stats &&
          [
            countLabel('stats.customers', stats.users.customers),
            countLabel('stats.technicians', stats.users.technicians),
            countLabel('stats.companies', stats.users.companies),
          ].join(' · ')
        }
      />
      <StatCard
        label={t('stats.heldInEscrow')}
        icon={<Wallet className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatCurrency(stats?.escrow.total, stats?.escrow.currency)}
        hint={
          stats &&
          t('stats.escrowBreakdown', { card: formatCurrency(stats.escrow.stripe), bancontact: formatCurrency(stats.escrow.bancontact) })
        }
      />
      <StatCard
        label={t('stats.pendingVerifications')}
        icon={<BadgeCheck className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatNumber(stats?.pendingVerifications.total)}
        hint={
          stats &&
          [
            countLabel('stats.technicians', stats.pendingVerifications.technicians),
            countLabel('stats.companies', stats.pendingVerifications.companies),
          ].join(' · ')
        }
      />
      <StatCard
        label={t('stats.platformRevenue')}
        icon={<Briefcase className="size-5" aria-hidden />}
        isLoading={isLoading}
        value={formatCurrency(stats?.revenue.total, stats?.revenue.currency)}
        hint={
          stats &&
          [countLabel('stats.jobs', stats.jobs.total), t('stats.commission', { amount: formatCurrency(stats.revenue.commission) })].join(' · ')
        }
      />
    </div>
  )
}
