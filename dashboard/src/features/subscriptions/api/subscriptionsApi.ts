import { api } from '@/core/api/axiosClient'
import type { ApiResponse, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { PackageBody, Subscriber, SubscriberDetail, SubscriberListParams, SubscriptionPackage, SubscriptionSettings } from '../types'

export const subscriptionsApi = {
  async listPackages(): Promise<SubscriptionPackage[]> {
    const response = await api.get<ApiResponse<SubscriptionPackage[]>>(API_ENDPOINTS.subscriptions.packages)
    return response.data.data
  },
  async createPackage(body: PackageBody): Promise<SubscriptionPackage> {
    const response = await api.post<ApiResponse<SubscriptionPackage>>(API_ENDPOINTS.subscriptions.packages, body)
    return response.data.data
  },
  async updatePackage(id: string, body: Partial<PackageBody>): Promise<SubscriptionPackage> {
    const response = await api.patch<ApiResponse<SubscriptionPackage>>(API_ENDPOINTS.subscriptions.package(id), body)
    return response.data.data
  },
  /** The backend deactivates (soft delete) the package. */
  async deactivatePackage(id: string): Promise<SubscriptionPackage> {
    const response = await api.delete<ApiResponse<SubscriptionPackage>>(API_ENDPOINTS.subscriptions.package(id))
    return response.data.data
  },
  async listSubscribers(params: SubscriberListParams): Promise<Paginated<Subscriber>> {
    const response = await api.get<ApiResponse<Paginated<Subscriber>>>(API_ENDPOINTS.subscriptions.subscribers, { params })
    return response.data.data
  },
  async getSubscriber(id: string): Promise<SubscriberDetail> {
    const response = await api.get<ApiResponse<SubscriberDetail>>(API_ENDPOINTS.subscriptions.subscriber(id))
    return response.data.data
  },
  async getSettings(): Promise<SubscriptionSettings> {
    const response = await api.get<ApiResponse<SubscriptionSettings>>(API_ENDPOINTS.subscriptions.settings)
    return response.data.data
  },
  async updateSettings(body: SubscriptionSettings): Promise<SubscriptionSettings> {
    const response = await api.patch<ApiResponse<SubscriptionSettings>>(API_ENDPOINTS.subscriptions.settings, body)
    return response.data.data
  },
}
