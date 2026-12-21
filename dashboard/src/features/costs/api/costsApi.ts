import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { CostSummary } from '../types'

export const costsApi = {
  async getSummary(): Promise<CostSummary> {
    const response = await api.get<ApiResponse<CostSummary>>(API_ENDPOINTS.costs.summary)
    return response.data.data
  },
  /** Replaces the whole stored object. */
  async saveSummary(summary: Record<string, unknown>): Promise<CostSummary> {
    const response = await api.put<ApiResponse<CostSummary>>(API_ENDPOINTS.costs.summary, summary)
    return response.data.data
  },
}
