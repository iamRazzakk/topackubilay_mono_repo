import { api } from '@/core/api/axiosClient'
import type { ApiResponse } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { CompanyVerification } from '../types'

export const verificationApi = {
  async get(): Promise<CompanyVerification> {
    const response = await api.get<ApiResponse<CompanyVerification>>(API_ENDPOINTS.company.verification)
    return response.data.data
  },
  /** multipart/form-data: vatNumber + registrationDocument + identityDocument. */
  async submit(input: { vatNumber: string; registrationDocument: File; identityDocument: File }): Promise<CompanyVerification> {
    const form = new FormData()
    form.append('vatNumber', input.vatNumber)
    form.append('registrationDocument', input.registrationDocument)
    form.append('identityDocument', input.identityDocument)
    const response = await api.post<ApiResponse<CompanyVerification>>(API_ENDPOINTS.company.verification, form, { timeout: 120_000 })
    return response.data.data
  },
}
