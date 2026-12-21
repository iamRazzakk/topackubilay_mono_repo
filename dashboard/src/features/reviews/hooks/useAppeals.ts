import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { reviewsApi, type AppealListParams } from '../api/reviewsApi'

export function useAppeals(params: AppealListParams) {
  return useQuery({
    queryKey: queryKeys.reviews.appeals(params),
    queryFn: () => reviewsApi.listAppeals(params),
    placeholderData: keepPreviousData,
  })
}
