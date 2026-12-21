import { Navigate, Outlet, useSearchParams } from 'react-router'

import { useAuthStore } from '@/core/store/authStore'

import { homePathFor } from './routes'

/** Signed in → back to `from` or the role's home (blocks the login page). */
export default function GuestRoute() {
  const token = useAuthStore((state) => state.token)
  const role = useAuthStore((state) => state.user?.role)
  const [searchParams] = useSearchParams()
  if (token) {
    const from = searchParams.get('from')
    const safeFrom = from && from.startsWith('/') && !from.startsWith('//') ? from : null
    return <Navigate to={safeFrom ?? homePathFor(role)} replace />
  }
  return <Outlet />
}
