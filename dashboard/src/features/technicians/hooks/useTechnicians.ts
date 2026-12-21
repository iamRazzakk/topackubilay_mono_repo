import { keepPreviousData, useQuery } from '@tanstack/react-query'

import type { ListParams } from '@/core/api/types'
import { queryKeys } from '@/core/constants/queryKeys'

import { techniciansApi, type TechnicianListParams } from '../api/techniciansApi'

export function useTechnicians(params: TechnicianListParams, enabled = true) {
  return useQuery({
    queryKey: queryKeys.technicians.list(params),
    queryFn: () => techniciansApi.list(params),
    placeholderData: keepPreviousData,
    enabled,
  })
}

export function useTechnicianApplications(params: ListParams, enabled = true) {
  return useQuery({
    queryKey: queryKeys.technicians.applications(params),
    queryFn: () => techniciansApi.listApplications(params),
    placeholderData: keepPreviousData,
    enabled,
  })
}
