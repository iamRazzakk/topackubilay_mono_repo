import { api } from '@/core/api/axiosClient'
import type { ApiResponse, ListParams, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { AppealDecision, AppealStatus, ReviewAppeal } from '../types'

export interface AppealListParams extends ListParams {
  status?: AppealStatus
}

export const reviewsApi = {
  async listAppeals(params: AppealListParams): Promise<Paginated<ReviewAppeal>> {
    const response = await api.get<ApiResponse<Paginated<ReviewAppeal>>>(API_ENDPOINTS.reviews.appeals, { params })
    return response.data.data
  },
  async resolveAppeal(id: string, decision: AppealDecision): Promise<ReviewAppeal> {
    const response = await api.post<ApiResponse<ReviewAppeal>>(API_ENDPOINTS.reviews.resolveAppeal(id), { decision })
    return response.data.data
  },
}
