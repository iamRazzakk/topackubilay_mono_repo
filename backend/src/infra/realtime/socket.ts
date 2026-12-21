import type { Server as HttpServer } from 'node:http';
import { createAdapter } from '@socket.io/redis-adapter';
import { Server } from 'socket.io';
import { env } from '../../config/env.js';
import { logger } from '../../config/logger.js';
import type { AuthUser } from '../../modules/auth/auth.types.js';
import { verifyAccessToken } from '../../modules/auth/session.service.js';
import { loadConversationFor } from '../../modules/chat/chat.access.js';
import { createRedisConnection } from '../cache/redis.js';

type Ack = (response: { ok: boolean; error?: string }) => void;

/**
 * Socket.IO gateway (same origin as the API). Rooms: user:<id>, company:<id>, conversation:<id>.
 * The Redis adapter fans events out across API replicas; the worker emits via redis-emitter.
 */
export function initSocket(httpServer: HttpServer): Server {
  const io = new Server(httpServer, {
    cors: { origin: env.CORS_ORIGINS, credentials: true },
    transports: ['websocket', 'polling'],
  });
  io.adapter(createAdapter(createRedisConnection('socket-pub'), createRedisConnection('socket-sub')));

  io.use(async (socket, next) => {
    const raw = (socket.handshake.auth?.token as string | undefined) ?? socket.handshake.headers.authorization?.replace(/^Bearer /, '');
    const user = raw ? await verifyAccessToken(raw) : null;
    if (!user) return next(new Error('unauthorized'));
    socket.data.user = user;
    next();
  });

  io.on('connection', (socket) => {
    const user = socket.data.user as AuthUser;
    void socket.join(`user:${user.id}`);
    if (user.companyId) void socket.join(`company:${user.companyId}`);

    socket.on('conversation:join', async (payload: { conversationId?: string }, ack?: Ack) => {
      try {
        const conversationId = String(payload?.conversationId ?? '');
        await loadConversationFor(user, conversationId);
        await socket.join(`conversation:${conversationId}`);
        ack?.({ ok: true });
      } catch (error) {
        ack?.({ ok: false, error: error instanceof Error ? error.message : 'Cannot join' });
      }
    });

    socket.on('conversation:leave', async (payload: { conversationId?: string }, ack?: Ack) => {
      await socket.leave(`conversation:${String(payload?.conversationId ?? '')}`);
      ack?.({ ok: true });
    });

    socket.on('conversation:typing', (payload: { conversationId?: string; isTyping?: boolean }) => {
      const room = `conversation:${String(payload?.conversationId ?? '')}`;
      if (!socket.rooms.has(room)) return; // only relayed from joined sockets
      socket.to(room).emit('conversation:typing', { conversationId: payload.conversationId, userId: user.id, isTyping: Boolean(payload.isTyping) });
    });
  });

  io.engine.on('connection_error', (error: { message: string }) => logger.debug({ err: error.message }, 'Socket connection error'));
  return io;
}
