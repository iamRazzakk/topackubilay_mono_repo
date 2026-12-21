import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { ServiceCategory } from '../types'

export interface ServiceCategoryBody {
  name: string
  startingRate?: number | null
  sortOrder?: number
  isActive?: boolean
}

export const serviceCategoriesApi = {
  /** Admins also see inactive categories. */
  async list(): Promise<ServiceCategory[]> {
    const response = await api.get<ApiResponse<ServiceCategory[]>>(API_ENDPOINTS.serviceCategories.list, {
      params: { includeInactive: 'true' },
    })
    return response.data.data
  },
  async create(body: ServiceCategoryBody): Promise<ServiceCategory> {
    const { startingRate, ...rest } = body
    const response = await api.post<ApiResponse<ServiceCategory>>(API_ENDPOINTS.serviceCategories.list, {
      ...rest,
      ...(startingRate == null ? {} : { startingRate }),
    })
    return response.data.data
  },
  async update(id: string, body: Partial<ServiceCategoryBody>): Promise<ServiceCategory> {
    const response = await api.patch<ApiResponse<ServiceCategory>>(API_ENDPOINTS.serviceCategories.detail(id), body)
    return response.data.data
  },
  async remove(id: string): Promise<void> {
    await api.delete(API_ENDPOINTS.serviceCategories.detail(id))
  },
}
