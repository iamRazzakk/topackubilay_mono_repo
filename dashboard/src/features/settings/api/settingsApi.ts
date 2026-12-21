import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { ContentType, SiteContent } from '../types'

export const settingsApi = {
  async getContent(type: ContentType): Promise<SiteContent> {
    const response = await api.get<ApiResponse<SiteContent>>(API_ENDPOINTS.settings.content(type))
    return response.data.data
  },
  /** The server sanitizes the HTML again before saving. */
  async saveContent(type: ContentType, content: string): Promise<SiteContent> {
    const response = await api.put<ApiResponse<SiteContent>>(API_ENDPOINTS.settings.content(type), { content })
    return response.data.data
  },
}
