import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { subscriptionsApi } from '../api/subscriptionsApi'
import type { PackageBody } from '../types'

export function useCreatePackage() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (body: PackageBody) => subscriptionsApi.createPackage(body),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.subscriptions.packages })
      toast.success(i18n.t('subscriptions:toast.created'))
    },
  })
}

export function useUpdatePackage() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: ({ id, body }: { id: string; body: Partial<PackageBody> }) => subscriptionsApi.updatePackage(id, body),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.subscriptions.packages })
      toast.success(i18n.t('subscriptions:toast.updated'))
    },
  })
}

export function useDeactivatePackage() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (id: string) => subscriptionsApi.deactivatePackage(id),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.subscriptions.packages })
      toast.success(i18n.t('subscriptions:toast.deactivated'))
    },
  })
}
