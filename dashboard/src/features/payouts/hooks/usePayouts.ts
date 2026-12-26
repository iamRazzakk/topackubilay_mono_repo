import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { getErrorMessage } from '@/core/api/apiError'
import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { payoutsApi } from '../api/payoutsApi'
import type { PayoutListParams } from '../types'

export function usePayouts(params: PayoutListParams) {
  return useQuery({
    queryKey: queryKeys.payouts.list(params),
    queryFn: () => payoutsApi.list(params),
    placeholderData: keepPreviousData,
  })
}

export function useRetryPayout() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (id: string) => payoutsApi.retry(id),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: queryKeys.payouts.all })
      toast.success(i18n.t('payouts:toast.queuedAgain'))
    },
    onError: (error) => toast.error(getErrorMessage(error)),
  })
}
