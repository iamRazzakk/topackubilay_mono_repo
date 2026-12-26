import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { grantsApi } from '../api/grantsApi'
import type { GrantBody } from '../types'

export function useCreateGrant() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (body: GrantBody) => grantsApi.create(body),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.grants.all })
      toast.success(i18n.t('grants:toast.created'))
    },
  })
}

export function useUpdateGrant() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: ({ id, body }: { id: string; body: Partial<GrantBody> }) => grantsApi.update(id, body),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.grants.all })
      toast.success(i18n.t('grants:toast.updated'))
    },
  })
}

export function useDeleteGrant() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (id: string) => grantsApi.remove(id),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.grants.all })
      toast.success(i18n.t('grants:toast.deleted'))
    },
  })
}
