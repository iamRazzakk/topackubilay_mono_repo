import { api } from '@/core/api/axiosClient'
import type { ApiResponse, ListParams, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import type { UserStatus } from '@/types/user'

import type { Technician } from '../types'

export interface TechnicianListParams extends ListParams {
  status?: UserStatus
}

export const techniciansApi = {
  async list(params: TechnicianListParams): Promise<Paginated<Technician>> {
    const response = await api.get<ApiResponse<Paginated<Technician>>>(API_ENDPOINTS.technicians.list, { params })
    return response.data.data
  },
  async listApplications(params: ListParams): Promise<Paginated<Technician>> {
    const response = await api.get<ApiResponse<Paginated<Technician>>>(API_ENDPOINTS.technicians.applications, { params })
    return response.data.data
  },
  async approve(id: string): Promise<Technician> {
    const response = await api.post<ApiResponse<Technician>>(API_ENDPOINTS.technicians.approve(id))
    return response.data.data
  },
  /** The backend requires a reason (1–1000 characters). */
  async reject(id: string, reason: string): Promise<Technician> {
    const response = await api.post<ApiResponse<Technician>>(API_ENDPOINTS.technicians.reject(id), { reason })
    return response.data.data
  },
  /** Block / unblock goes through the users endpoint. */
  async setStatus(id: string, status: 'active' | 'blocked'): Promise<void> {
    await api.patch(API_ENDPOINTS.users.status(id), { status })
  },
  async remove(id: string): Promise<void> {
    await api.delete(API_ENDPOINTS.users.detail(id))
  },
}
