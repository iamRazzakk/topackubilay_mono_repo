import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { employeesApi } from '../api/employeesApi'
import type { EmployeeListParams } from '../types'

export function useEmployees(params: EmployeeListParams) {
  return useQuery({
    queryKey: queryKeys.company.employees(params),
    queryFn: () => employeesApi.list(params),
    placeholderData: keepPreviousData,
  })
}
