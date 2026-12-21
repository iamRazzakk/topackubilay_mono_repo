import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import type { User } from '@/types/user'

export interface LoginResponse {
  token: string
  refreshToken: string
  user: User
}

export const authApi = {
  async login(body: { email: string; password: string }): Promise<LoginResponse> {
    const response = await api.post<ApiResponse<LoginResponse>>(API_ENDPOINTS.auth.login, body, { skipAuthRefresh: true })
    return response.data.data
  },
  async forgotPassword(email: string): Promise<void> {
    await api.post(API_ENDPOINTS.auth.forgotPassword, { email }, { skipAuthRefresh: true })
  },
  async resetPassword(body: { email: string; code: string; newPassword: string }): Promise<void> {
    await api.post(API_ENDPOINTS.auth.resetPassword, body, { skipAuthRefresh: true })
  },
}
