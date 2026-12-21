import { useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { overviewApi } from '../api/overviewApi'

export function useDashboardStats() {
  return useQuery({ queryKey: queryKeys.overview.stats, queryFn: overviewApi.getStats })
}
