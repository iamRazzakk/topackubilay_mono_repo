import { api } from '@/core/api/axiosClient'
import type { ApiResponse, ListParams, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import type { UserRole, UserStatus } from '@/types/user'

/** toPublicUser() on the backend: GET /users, GET /users/:id. */
export interface AppUser {
  id: string
  name: string
  email: string
  phone?: string
  avatar?: string | null
  bio?: string
  address?: string
  role: UserRole
  status: UserStatus
  companyId?: string
  skill?: string
  note?: string
  language?: string
  rating: { average: number; count: number }
  biometricEnabled?: boolean
  mustChangePassword?: boolean
  createdAt: string
}

/** The backend lists customers when no role is given. */
export interface UserListParams extends ListParams {
  role?: UserRole
  status?: UserStatus
}

export type ChangeableUserStatus = Extract<UserStatus, 'active' | 'blocked'>

export const usersApi = {
  async list(params: UserListParams): Promise<Paginated<AppUser>> {
    const response = await api.get<ApiResponse<Paginated<AppUser>>>(API_ENDPOINTS.users.list, { params })
    return response.data.data
  },
  async get(id: string): Promise<AppUser> {
    const response = await api.get<ApiResponse<AppUser>>(API_ENDPOINTS.users.detail(id))
    return response.data.data
  },
  async setStatus(id: string, status: ChangeableUserStatus): Promise<AppUser> {
    const response = await api.patch<ApiResponse<AppUser>>(API_ENDPOINTS.users.status(id), { status })
    return response.data.data
  },
  async remove(id: string): Promise<void> {
    await api.delete(API_ENDPOINTS.users.detail(id))
  },
}
