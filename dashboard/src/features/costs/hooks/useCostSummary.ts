import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { costsApi } from '../api/costsApi'

export function useCostSummary() {
  return useQuery({ queryKey: queryKeys.costs.all, queryFn: costsApi.getSummary })
}

export function useSaveCostSummary() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (summary: Record<string, unknown>) => costsApi.saveSummary(summary),
    onSuccess: (summary) => {
      queryClient.setQueryData(queryKeys.costs.all, summary)
      toast.success(i18n.t('costs:toast.saved'))
    },
  })
}
