import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { Grant, GrantBody, GrantListParams } from '../types'

export const grantsApi = {
  /** Not paginated: the backend returns up to 500 grants, newest first. */
  async list(params: GrantListParams): Promise<Grant[]> {
    const response = await api.get<ApiResponse<Grant[]>>(API_ENDPOINTS.grants.list, { params })
    return response.data.data
  },
  async create(body: GrantBody): Promise<Grant> {
    const response = await api.post<ApiResponse<Grant>>(API_ENDPOINTS.grants.list, body)
    return response.data.data
  },
  async update(id: string, body: Partial<GrantBody>): Promise<Grant> {
    const response = await api.patch<ApiResponse<Grant>>(API_ENDPOINTS.grants.detail(id), body)
    return response.data.data
  },
  async remove(id: string): Promise<void> {
    await api.delete(API_ENDPOINTS.grants.detail(id))
  },
}
