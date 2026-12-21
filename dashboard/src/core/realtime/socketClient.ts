import { io, type Socket } from 'socket.io-client'

import { env } from '@/core/config/env'

export const SOCKET_EVENTS = {
  messageNew: 'message:new',
  messageRead: 'message:read',
  quotationUpdated: 'quotation:updated',
  conversationUpdated: 'conversation:updated',
  conversationJoin: 'conversation:join',
  conversationLeave: 'conversation:leave',
} as const

let socket: Socket | null = null

/** One shared connection to the API origin (websocket only, token in the handshake). */
export function connectSocket(token: string): Socket {
  if (socket) {
    socket.auth = { token }
    if (!socket.connected) socket.connect()
    return socket
  }
  socket = io(env.apiOrigin, { auth: { token }, transports: ['websocket'], reconnectionDelayMax: 10_000 })
  return socket
}

export function getSocket(): Socket | null {
  return socket
}

export function disconnectSocket(): void {
  socket?.disconnect()
  socket = null
}
