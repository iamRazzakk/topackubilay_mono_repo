import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import { toast } from '@/core/store/toastStore'

import { conversationsApi } from '../api/conversationsApi'
import { CONVERSATION_LIST_KEY } from '../constants'
import type { CreateQuotationBody } from '../types'

export function useCreateQuotation(conversationId: string) {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (body: CreateQuotationBody) => conversationsApi.createQuotation(conversationId, body),
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.messages(conversationId) })
      void queryClient.invalidateQueries({ queryKey: CONVERSATION_LIST_KEY })
      void queryClient.invalidateQueries({ queryKey: ['company', 'work'] })
      toast.success('Quotation sent to the customer.')
    },
  })
}

export function useWithdrawQuotation(conversationId: string) {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (quotationId: string) => conversationsApi.withdrawQuotation(conversationId, quotationId),
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.messages(conversationId) })
      toast.success('Quotation withdrawn.')
    },
  })
}
