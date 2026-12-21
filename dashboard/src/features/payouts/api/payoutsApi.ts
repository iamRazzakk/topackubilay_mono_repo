import { api } from '@/core/api/axiosClient'
import type { ApiResponse, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { Payout, PayoutListParams } from '../types'

export const payoutsApi = {
  async list(params: PayoutListParams): Promise<Paginated<Payout>> {
    const response = await api.get<ApiResponse<Paginated<Payout>>>(API_ENDPOINTS.payouts.list, { params })
    return response.data.data
  },
  /** Only failed payouts can be retried; the payout goes back to pending. */
  async retry(id: string): Promise<Payout> {
    const response = await api.post<ApiResponse<Payout>>(API_ENDPOINTS.payouts.retry(id))
    return response.data.data
  },
}
