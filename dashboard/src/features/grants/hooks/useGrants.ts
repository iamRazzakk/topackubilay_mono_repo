import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { grantsApi } from '../api/grantsApi'
import type { GrantListParams } from '../types'

export function useGrants(params: GrantListParams) {
  return useQuery({
    queryKey: queryKeys.grants.list(params),
    queryFn: () => grantsApi.list(params),
    placeholderData: keepPreviousData,
  })
}
