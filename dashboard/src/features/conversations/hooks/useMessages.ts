import { useInfiniteQuery, useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { conversationsApi } from '../api/conversationsApi'
import { CONVERSATION_LIST_KEY } from '../constants'
import type { MessagesPage } from '../types'

/** Newest page first; `fetchNextPage` loads older messages (cursor = `before`). */
export function useMessages(conversationId: string | null | undefined) {
  return useInfiniteQuery({
    queryKey: queryKeys.conversations.messages(conversationId ?? ''),
    queryFn: ({ pageParam }) => conversationsApi.messages(conversationId as string, pageParam),
    initialPageParam: undefined as string | undefined,
    getNextPageParam: (lastPage: MessagesPage) => lastPage.nextCursor ?? undefined,
    enabled: Boolean(conversationId),
  })
}

export function useSendMessage(conversationId: string) {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (text: string) => conversationsApi.sendMessage(conversationId, text),
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.messages(conversationId) })
      void queryClient.invalidateQueries({ queryKey: CONVERSATION_LIST_KEY })
    },
  })
}

export function useMarkConversationRead() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (conversationId: string) => conversationsApi.markRead(conversationId),
    onSuccess: () => {
      void queryClient.invalidateQueries({ queryKey: CONVERSATION_LIST_KEY })
      void queryClient.invalidateQueries({ queryKey: queryKeys.company.stats })
    },
  })
}
