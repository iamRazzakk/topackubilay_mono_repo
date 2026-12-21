import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { overviewApi } from '../api/overviewApi'
import type { RevenuePeriod } from '../types'

export function useRevenue(period: RevenuePeriod) {
  return useQuery({
    queryKey: queryKeys.overview.revenue({ period }),
    queryFn: () => overviewApi.getRevenue(period),
    placeholderData: keepPreviousData,
  })
}
