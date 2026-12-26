import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { subscriptionsApi } from '../api/subscriptionsApi'
import type { SubscriberListParams } from '../types'

export function useSubscribers(params: SubscriberListParams) {
  return useQuery({
    queryKey: queryKeys.subscriptions.subscribers(params),
    queryFn: () => subscriptionsApi.listSubscribers(params),
    placeholderData: keepPreviousData,
  })
}
