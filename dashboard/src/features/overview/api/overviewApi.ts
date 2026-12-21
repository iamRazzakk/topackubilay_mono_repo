import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { DashboardStats, RevenuePeriod, RevenuePoint } from '../types'

export const overviewApi = {
  async getStats(): Promise<DashboardStats> {
    const response = await api.get<ApiResponse<DashboardStats>>(API_ENDPOINTS.dashboard.stats)
    return response.data.data
  },
  async getRevenue(period: RevenuePeriod): Promise<RevenuePoint[]> {
    const response = await api.get<ApiResponse<RevenuePoint[]>>(API_ENDPOINTS.dashboard.revenue, { params: { period } })
    return response.data.data
  },
}
