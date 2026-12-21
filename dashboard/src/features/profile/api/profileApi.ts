import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import type { User } from '@/types/user'

export interface ProfileBody {
  name?: string
  phone?: string
}

export interface PasswordBody {
  currentPassword: string
  newPassword: string
}

/** POST /auth/change-password revokes every session and returns a fresh one. */
export interface SessionResponse {
  token: string
  refreshToken: string
  user: User
}

export const profileApi = {
  async get(): Promise<User> {
    const response = await api.get<ApiResponse<User>>(API_ENDPOINTS.profile)
    return response.data.data
  },
  async update(body: ProfileBody): Promise<User> {
    const response = await api.patch<ApiResponse<User>>(API_ENDPOINTS.profile, body)
    return response.data.data
  },
  async changePassword(body: PasswordBody): Promise<SessionResponse> {
    const response = await api.post<ApiResponse<SessionResponse>>(API_ENDPOINTS.auth.changePassword, body)
    return response.data.data
  },
}
