import type { UserRole } from '@/types/user'

export type ListedUserRole = Exclude<UserRole, 'admin'>

export const USER_ROLE_OPTIONS: Array<{ value: ListedUserRole; label: string }> = [
  { value: 'customer', label: 'Customers' },
  { value: 'technician', label: 'Technicians' },
  { value: 'employee', label: 'Employees' },
  { value: 'company_admin', label: 'Company admins' },
]

export const USER_ROLE_LABELS: Record<UserRole, string> = {
  customer: 'Customer',
  technician: 'Technician',
  employee: 'Employee',
  admin: 'Admin',
  company_admin: 'Company admin',
}
