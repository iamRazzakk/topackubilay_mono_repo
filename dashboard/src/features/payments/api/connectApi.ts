import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { ConnectStatus, StripeLink } from '../types'

export const connectApi = {
  async status(): Promise<ConnectStatus> {
    const response = await api.get<ApiResponse<ConnectStatus>>(API_ENDPOINTS.connect.status)
    return response.data.data
  },
  /** The server builds the return URLs: DASHBOARD_URL/company/payments?onboarding=done|refresh. */
  async onboardingLink(): Promise<StripeLink> {
    const response = await api.post<ApiResponse<StripeLink>>(API_ENDPOINTS.connect.onboardingLink)
    return response.data.data
  },
  async dashboardLink(): Promise<StripeLink> {
    const response = await api.post<ApiResponse<StripeLink>>(API_ENDPOINTS.connect.dashboardLink)
    return response.data.data
  },
}
