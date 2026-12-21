import { api } from '@/core/api/axiosClient'
import type { ApiResponse, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import type { Employee, EmployeeListParams } from '../types'

export interface EmployeeBody {
  name: string
  email: string
  phone?: string
  skill?: string
  note?: string
}

export const employeesApi = {
  async list(params: EmployeeListParams): Promise<Paginated<Employee>> {
    const response = await api.get<ApiResponse<Paginated<Employee>>>(API_ENDPOINTS.company.employees, { params })
    return response.data.data
  },
  /** The new account gets a temporary password by email. */
  async create(body: EmployeeBody): Promise<Employee> {
    const response = await api.post<ApiResponse<Employee>>(API_ENDPOINTS.company.employees, body)
    return response.data.data
  },
  async update(id: string, body: Partial<EmployeeBody>): Promise<Employee> {
    const response = await api.patch<ApiResponse<Employee>>(API_ENDPOINTS.company.employee(id), body)
    return response.data.data
  },
  async setStatus(id: string, status: 'active' | 'blocked'): Promise<Employee> {
    const response = await api.patch<ApiResponse<Employee>>(API_ENDPOINTS.company.employeeStatus(id), { status })
    return response.data.data
  },
  async remove(id: string): Promise<void> {
    await api.delete(API_ENDPOINTS.company.employee(id))
  },
}
