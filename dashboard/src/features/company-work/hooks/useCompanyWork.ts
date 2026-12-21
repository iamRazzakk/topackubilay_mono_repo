import { keepPreviousData, useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { companyWorkApi } from '../api/companyWorkApi'
import { COMPANY_WORK_KEY } from '../constants'
import type { WorkListParams } from '../types'

export function useCompanyWork(params: WorkListParams) {
  return useQuery({
    queryKey: queryKeys.company.work(params),
    queryFn: () => companyWorkApi.listWork(params),
    placeholderData: keepPreviousData,
  })
}

/** POST /company/work/:assetId/conversation → the conversation (new or existing). */
export function useOpenWorkConversation() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (assetId: string) => companyWorkApi.openConversation(assetId),
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: COMPANY_WORK_KEY })
      void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.all })
    },
  })
}
