import { useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { subscriptionsApi } from '../api/subscriptionsApi'

export function usePackages() {
  return useQuery({ queryKey: queryKeys.subscriptions.packages, queryFn: subscriptionsApi.listPackages })
}
