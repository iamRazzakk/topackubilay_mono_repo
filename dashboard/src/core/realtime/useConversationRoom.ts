import { useEffect } from 'react'

import { useAuthStore } from '@/core/store/authStore'

import { getSocket, SOCKET_EVENTS } from './socketClient'

/** Join a conversation room while its thread is open (live messages + read receipts). */
export function useConversationRoom(conversationId: string | null | undefined) {
  const token = useAuthStore((state) => state.token)

  useEffect(() => {
    const socket = getSocket()
    if (!socket || !conversationId) return
    const join = () => socket.emit(SOCKET_EVENTS.conversationJoin, { conversationId })
    if (socket.connected) join()
    socket.on('connect', join)
    return () => {
      socket.off('connect', join)
      socket.emit(SOCKET_EVENTS.conversationLeave, { conversationId })
    }
  }, [conversationId, token])
}
