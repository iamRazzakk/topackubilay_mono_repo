import HeroBanner from '@/core/components/HeroBanner'
import { useAuthStore } from '@/core/store/authStore'

import RevenueChart from '../components/RevenueChart'
import StatsGrid from '../components/StatsGrid'

export default function OverviewPage() {
  const user = useAuthStore((state) => state.user)
  const firstName = user?.name?.split(' ')[0]

  return (
    <div className="space-y-6">
      <HeroBanner
        className="mb-0"
        title={firstName ? `Welcome back, ${firstName}` : 'Welcome back'}
        subtitle="Users, money held in escrow, verifications waiting for you and revenue at a glance."
      />
      <StatsGrid />
      <RevenueChart />
    </div>
  )
}
