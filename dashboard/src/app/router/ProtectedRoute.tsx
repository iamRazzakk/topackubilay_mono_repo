import { Navigate, Outlet, useLocation } from 'react-router'

import { useAuthStore } from '@/core/store/authStore'

import { ROUTES } from './routes'

/** No token → /login (remembers where the user was going). */
export default function ProtectedRoute() {
  const token = useAuthStore((state) => state.token)
  const location = useLocation()
  if (!token) {
    const from = location.pathname + location.search
    return <Navigate to={`${ROUTES.LOGIN}?from=${encodeURIComponent(from)}`} replace />
  }
  return <Outlet />
}
