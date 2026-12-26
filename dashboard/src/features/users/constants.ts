import type { UserRole } from '@/types/user'

export type ListedUserRole = Exclude<UserRole, 'admin'>

/** Role filter tabs; `labelKey` is translated at render (users namespace). */
export const USER_ROLE_OPTIONS: Array<{ value: ListedUserRole; labelKey: string }> = [
  { value: 'customer', labelKey: 'roleFilters.customer' },
  { value: 'technician', labelKey: 'roleFilters.technician' },
  { value: 'employee', labelKey: 'roleFilters.employee' },
  { value: 'company_admin', labelKey: 'roleFilters.company_admin' },
]

/** Translation key (common namespace) of each role's label. */
export const USER_ROLE_LABEL_KEYS: Record<UserRole, string> = {
  customer: 'common:roles.customer',
  technician: 'common:roles.technician',
  employee: 'common:roles.employee',
  admin: 'common:roles.admin',
  company_admin: 'common:roles.company_admin',
}
