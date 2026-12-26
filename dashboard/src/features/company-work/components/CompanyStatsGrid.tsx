import { BriefcaseBusiness, CheckCircle2, Hourglass, Users, Wallet } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { formatCurrency, formatNumber } from '@/core/utils/format'

import type { CompanyStats } from '../types'
import CountCard from './CountCard'

export interface CompanyStatsGridProps {
  stats: CompanyStats | undefined
  isLoading?: boolean
}

export default function CompanyStatsGrid({ stats, isLoading }: CompanyStatsGridProps) {
  const { t } = useTranslation('company-work')
  const loading = isLoading || !stats
  return (
    <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3 desk:grid-cols-5">
      <CountCard
        label={t('stats.employees')}
        icon={<Users className="size-5" aria-hidden />}
        value={formatNumber(stats?.employees)}
        hint={stats && t('stats.activeEmployees', { count: stats.activeEmployees, value: formatNumber(stats.activeEmployees) })}
        isLoading={loading}
      />
      <CountCard
        label={t('stats.projectsInQueue')}
        icon={<Hourglass className="size-5" aria-hidden />}
        value={formatNumber(stats?.projectsInQueue)}
        hint={t('stats.projectsInQueueHint')}
        isLoading={loading}
      />
      <CountCard
        label={t('stats.activeJobs')}
        icon={<BriefcaseBusiness className="size-5" aria-hidden />}
        value={formatNumber(stats?.activeJobs)}
        hint={stats && t('stats.totalJobs', { count: stats.totalJobs, value: formatNumber(stats.totalJobs) })}
        isLoading={loading}
      />
      <CountCard
        label={t('stats.completedThisMonth')}
        icon={<CheckCircle2 className="size-5" aria-hidden />}
        value={formatNumber(stats?.completedThisMonth)}
        hint={stats && t('stats.completedOverall', { count: stats.completedJobs, value: formatNumber(stats.completedJobs) })}
        isLoading={loading}
      />
      <CountCard
        label={t('stats.earnings')}
        icon={<Wallet className="size-5" aria-hidden />}
        value={formatCurrency(stats?.earnings.total, stats?.earnings.currency)}
        hint={stats && t('stats.pendingPayout', { amount: formatCurrency(stats.earnings.pending, stats.earnings.currency) })}
        isLoading={loading}
      />
    </div>
  )
}
