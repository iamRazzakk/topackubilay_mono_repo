import type { UserStatus } from '@/types/user'

/** GET /company/employees item (toPublicUser in backend/src/models/user.model.ts). */
export interface Employee {
  id: string
  name: string
  email: string
  phone?: string
  avatar?: string
  skill?: string
  note?: string
  status: UserStatus
  mustChangePassword?: boolean
  createdAt: string
}

export type EmployeeStatusFilter = 'all' | 'active' | 'blocked'

export interface EmployeeListParams {
  page?: number
  limit?: number
  search?: string
  status?: 'active' | 'blocked'
}
