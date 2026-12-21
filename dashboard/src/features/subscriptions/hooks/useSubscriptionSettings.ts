import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import { toast } from '@/core/store/toastStore'

import { subscriptionsApi } from '../api/subscriptionsApi'

export function useSubscriptionSettings() {
  return useQuery({ queryKey: queryKeys.subscriptions.settings, queryFn: subscriptionsApi.getSettings })
}

export function useUpdateSubscriptionSettings() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (enabled: boolean) => subscriptionsApi.updateSettings({ enabled }),
    onSuccess: (settings) => {
      queryClient.setQueryData(queryKeys.subscriptions.settings, settings)
      toast.success(settings.enabled ? 'Subscription sales turned on' : 'Subscription sales turned off')
    },
  })
}
