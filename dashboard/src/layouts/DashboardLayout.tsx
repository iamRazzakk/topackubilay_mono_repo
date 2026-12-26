import { useTranslation } from 'react-i18next'
import { Outlet, useNavigation } from 'react-router'

import PasswordChangeBanner from './components/PasswordChangeBanner'
import Sidebar from './components/Sidebar'
import Topbar from './components/Topbar'

export default function DashboardLayout() {
  const { t } = useTranslation()
  // "loading" while the next page's code is being fetched (lazy routes).
  const isNavigating = useNavigation().state === 'loading'

  return (
    <div className="min-h-screen">
      {isNavigating && (
        <div role="progressbar" aria-label={t('common:components.loadingPage')} className="fixed inset-x-0 top-0 z-50 h-0.5 overflow-hidden">
          <div className="h-full w-1/3 animate-route-progress bg-primary" />
        </div>
      )}
      <Sidebar />
      <div className="lg:pl-64">
        <Topbar />
        <main className="mx-auto max-w-[100rem] p-4 sm:p-6 lg:p-8">
          <PasswordChangeBanner />
          <Outlet />
        </main>
      </div>
    </div>
  )
}
