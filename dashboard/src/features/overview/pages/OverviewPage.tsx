import { useTranslation } from 'react-i18next'

import HeroBanner from '@/core/components/HeroBanner'
import { useAuthStore } from '@/core/store/authStore'

import RevenueChart from '../components/RevenueChart'
import StatsGrid from '../components/StatsGrid'

export default function OverviewPage() {
  const { t } = useTranslation('overview')
  const user = useAuthStore((state) => state.user)
  const firstName = user?.name?.split(' ')[0]

  return (
    <div className="space-y-6">
      <HeroBanner
        className="mb-0"
        title={firstName ? t('hero.welcome', { name: firstName }) : t('hero.welcomeNoName')}
        subtitle={t('hero.subtitle')}
      />
      <StatsGrid />
      <RevenueChart />
    </div>
  )
}
