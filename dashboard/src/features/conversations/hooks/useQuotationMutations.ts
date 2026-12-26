import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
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
      toast.success(i18n.t('conversations:toast.quotationSent'))
    },
  })
}

export function useWithdrawQuotation(conversationId: string) {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (quotationId: string) => conversationsApi.withdrawQuotation(conversationId, quotationId),
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.messages(conversationId) })
      toast.success(i18n.t('conversations:toast.quotationWithdrawn'))
    },
  })
}
