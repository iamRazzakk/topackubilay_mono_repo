import { api } from '@/core/api/axiosClient'
import type { ApiResponse, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import type { Conversation } from '@/features/conversations/types'

import type { CompanyStats, WorkListParams, WorkRequest } from '../types'

export const companyWorkApi = {
  async stats(): Promise<CompanyStats> {
    const response = await api.get<ApiResponse<CompanyStats>>(API_ENDPOINTS.company.stats)
    return response.data.data
  },
  async listWork(params: WorkListParams): Promise<Paginated<WorkRequest>> {
    const response = await api.get<ApiResponse<Paginated<WorkRequest>>>(API_ENDPOINTS.company.work, { params })
    return response.data.data
  },
  /** Returns the existing thread with the request's customer, or creates it. */
  async openConversation(assetId: string): Promise<Conversation> {
    const response = await api.post<ApiResponse<Conversation>>(API_ENDPOINTS.company.workConversation(assetId))
    return response.data.data
  },
}
