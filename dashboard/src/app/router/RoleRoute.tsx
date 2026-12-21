import { Navigate, Outlet } from 'react-router'

import { useAuthStore } from '@/core/store/authStore'
import type { DashboardRole } from '@/types/user'

import { homePathFor } from './routes'

/** Other roles are sent to their own home. */
export default function RoleRoute({ allow }: { allow: DashboardRole[] }) {
  const role = useAuthStore((state) => state.user?.role)
  if (!role || !(allow as string[]).includes(role)) return <Navigate to={homePathFor(role)} replace />
  return <Outlet />
}
