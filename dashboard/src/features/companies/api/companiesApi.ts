import { api } from '@/core/api/axiosClient'
import type { ApiResponse, ListParams, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { CompanyBody } from '../schemas/companySchemas'
import type { Company, CompanyStatus, CompanyVerificationStatus } from '../types'

export interface CompanyListParams extends ListParams {
  status?: CompanyStatus
  verificationStatus?: CompanyVerificationStatus
}

export const companiesApi = {
  async list(params: CompanyListParams): Promise<Paginated<Company>> {
    const response = await api.get<ApiResponse<Paginated<Company>>>(API_ENDPOINTS.companies.list, { params })
    return response.data.data
  },
  /** Also creates the company_admin login and emails a temporary password. */
  async create(body: CompanyBody): Promise<Company> {
    const response = await api.post<ApiResponse<Company>>(API_ENDPOINTS.companies.list, body)
    return response.data.data
  },
  async update(id: string, body: Partial<CompanyBody>): Promise<Company> {
    const response = await api.patch<ApiResponse<Company>>(API_ENDPOINTS.companies.detail(id), body)
    return response.data.data
  },
  async setStatus(id: string, status: CompanyStatus): Promise<Company> {
    const response = await api.patch<ApiResponse<Company>>(API_ENDPOINTS.companies.status(id), { status })
    return response.data.data
  },
  async remove(id: string): Promise<void> {
    await api.delete(API_ENDPOINTS.companies.detail(id))
  },
  async approveVerification(id: string): Promise<Company> {
    const response = await api.post<ApiResponse<Company>>(API_ENDPOINTS.companies.approveVerification(id))
    return response.data.data
  },
  async rejectVerification(id: string, reason: string): Promise<Company> {
    const response = await api.post<ApiResponse<Company>>(API_ENDPOINTS.companies.rejectVerification(id), { reason })
    return response.data.data
  },
}
