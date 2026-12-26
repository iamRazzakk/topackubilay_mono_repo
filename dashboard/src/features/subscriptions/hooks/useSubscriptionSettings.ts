import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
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
      toast.success(i18n.t(settings.enabled ? 'subscriptions:toast.salesOn' : 'subscriptions:toast.salesOff'))
    },
  })
}
