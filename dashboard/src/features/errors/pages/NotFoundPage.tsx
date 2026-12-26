import { useTranslation } from 'react-i18next'
import { Link } from 'react-router'

import { homePathFor } from '@/app/router/routes'
import { useAuthStore } from '@/core/store/authStore'

export default function NotFoundPage() {
  const { t } = useTranslation('errors')
  const role = useAuthStore((state) => state.user?.role)
  return (
    <main className="grid min-h-screen place-items-center px-6 text-center">
      <div>
        <p className="text-6xl font-bold text-primary">404</p>
        <h1 className="mt-4 text-2xl font-semibold">{t('notFound.title')}</h1>
        <p className="mt-2 text-slate-500 dark:text-slate-400">{t('notFound.description')}</p>
        <Link to={homePathFor(role)} className="mt-6 inline-flex h-10 items-center rounded-lg bg-primary px-4 text-sm font-medium text-white hover:bg-primary-hover">
          {t('notFound.backToDashboard')}
        </Link>
      </div>
    </main>
  )
}
