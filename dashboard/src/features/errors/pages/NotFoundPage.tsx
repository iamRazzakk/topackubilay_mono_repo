import { Link } from 'react-router'

import { homePathFor } from '@/app/router/routes'
import { useAuthStore } from '@/core/store/authStore'

export default function NotFoundPage() {
  const role = useAuthStore((state) => state.user?.role)
  return (
    <main className="grid min-h-screen place-items-center px-6 text-center">
      <div>
        <p className="text-6xl font-bold text-primary">404</p>
        <h1 className="mt-4 text-2xl font-semibold">Page not found</h1>
        <p className="mt-2 text-slate-500 dark:text-slate-400">The page you are looking for does not exist or was moved.</p>
        <Link to={homePathFor(role)} className="mt-6 inline-flex h-10 items-center rounded-lg bg-primary px-4 text-sm font-medium text-white hover:bg-primary-hover">
          Back to dashboard
        </Link>
      </div>
    </main>
  )
}
