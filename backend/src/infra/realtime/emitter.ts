import { Emitter } from '@socket.io/redis-emitter';
import { createRedisConnection } from '../cache/redis.js';

/**
 * Emits to sockets on any API replica through Redis, from the API or the worker.
 * Rooms: user:<id>, company:<id>, conversation:<id>.
 */
let emitter: Emitter | undefined;
function getEmitter(): Emitter {
  emitter ??= new Emitter(createRedisConnection('emitter'));
  return emitter;
}

export function emitToUser(userId: string, event: string, payload: unknown): void {
  getEmitter().to(`user:${userId}`).emit(event, payload);
}

export function emitToUsers(userIds: string[], event: string, payload: unknown): void {
  if (!userIds.length) return;
  getEmitter().to(userIds.map((id) => `user:${id}`)).emit(event, payload);
}

export function emitToCompany(companyId: string, event: string, payload: unknown): void {
  getEmitter().to(`company:${companyId}`).emit(event, payload);
}

export function emitToConversation(conversationId: string, event: string, payload: unknown): void {
  getEmitter().to(`conversation:${conversationId}`).emit(event, payload);
}
