import { useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { subscriptionsApi } from '../api/subscriptionsApi'

export function useSubscriber(id: string | undefined) {
  return useQuery({
    queryKey: queryKeys.subscriptions.subscriber(id ?? ''),
    queryFn: () => subscriptionsApi.getSubscriber(id as string),
    enabled: Boolean(id),
  })
}
