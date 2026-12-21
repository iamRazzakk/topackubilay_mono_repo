/** pending/rejected only apply to technicians waiting for (or refused) verification. */
export type UserStatus = 'active' | 'blocked' | 'pending' | 'rejected'
/**
 * customer, technician, employee: mobile app accounts.
 * admin: platform admin. company_admin: a company's own admin (company panel under /company).
 */
export type UserRole = 'customer' | 'technician' | 'employee' | 'admin' | 'company_admin'

/** Roles that may sign in to the dashboard. */
export type DashboardRole = Extract<UserRole, 'admin' | 'company_admin'>

export interface User {
  id: string
  name: string
  email: string
  phone?: string
  avatar?: string
  role: UserRole
  status: UserStatus
  /** Set for accounts created with an emailed temporary password until the owner picks a new one. */
  mustChangePassword?: boolean
  createdAt: string
}
