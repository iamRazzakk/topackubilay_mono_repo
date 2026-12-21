import { useQueryClient } from '@tanstack/react-query'
import { useEffect, type ReactNode } from 'react'

import { queryKeys } from '@/core/constants/queryKeys'
import { useAuthStore } from '@/core/store/authStore'

import { connectSocket, disconnectSocket, SOCKET_EVENTS } from './socketClient'

/** Connects while a company admin is signed in (reconnects on token refresh); socket events → query invalidation. */
export default function RealtimeProvider({ children }: { children: ReactNode }) {
  const token = useAuthStore((state) => state.token)
  const role = useAuthStore((state) => state.user?.role)
  const queryClient = useQueryClient()

  useEffect(() => {
    if (!token || role !== 'company_admin') {
      disconnectSocket()
      return
    }
    const socket = connectSocket(token)

    const onMessage = (payload: { conversationId?: string }) => {
      if (payload?.conversationId) {
        void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.messages(payload.conversationId) })
      }
      void queryClient.invalidateQueries({ queryKey: ['conversations', 'list'] })
    }
    const onConversation = () => {
      void queryClient.invalidateQueries({ queryKey: queryKeys.conversations.all })
      void queryClient.invalidateQueries({ queryKey: queryKeys.company.stats })
    }

    socket.on(SOCKET_EVENTS.messageNew, onMessage)
    socket.on(SOCKET_EVENTS.messageRead, onMessage)
    socket.on(SOCKET_EVENTS.quotationUpdated, onConversation)
    socket.on(SOCKET_EVENTS.conversationUpdated, onConversation)
    return () => {
      socket.off(SOCKET_EVENTS.messageNew, onMessage)
      socket.off(SOCKET_EVENTS.messageRead, onMessage)
      socket.off(SOCKET_EVENTS.quotationUpdated, onConversation)
      socket.off(SOCKET_EVENTS.conversationUpdated, onConversation)
    }
  }, [token, role, queryClient])

  useEffect(() => () => disconnectSocket(), [])

  return <>{children}</>
}
