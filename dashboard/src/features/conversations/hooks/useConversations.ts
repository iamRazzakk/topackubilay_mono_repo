import { keepPreviousData, useQuery } from '@tanstack/react-query'

import type { ListParams } from '@/core/api/types'
import { queryKeys } from '@/core/constants/queryKeys'

import { conversationsApi } from '../api/conversationsApi'
import { conversationDetailKey } from '../constants'

export function useConversations(params: ListParams) {
  return useQuery({
    queryKey: queryKeys.conversations.list(params),
    queryFn: () => conversationsApi.list(params),
    placeholderData: keepPreviousData,
  })
}

export function useConversation(conversationId: string | null | undefined) {
  return useQuery({
    queryKey: conversationDetailKey(conversationId ?? ''),
    queryFn: () => conversationsApi.detail(conversationId as string),
    enabled: Boolean(conversationId),
  })
}
