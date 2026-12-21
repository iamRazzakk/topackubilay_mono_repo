import { logger } from '../../config/logger.js';
import { enqueueNotification } from '../../infra/queue/queues.js';
import { emitToUser } from '../../infra/realtime/emitter.js';
import { NotificationModel } from '../../models/notification.model.js';

export interface NotifyInput {
  type: string;
  title: string;
  body: string;
  data?: Record<string, string>;
}

/**
 * In-app notification row + socket event (synchronous) and a push (queued).
 * Never throws: a failed notification must not fail the business action.
 */
export async function notifyUsers(userIds: Array<string | null | undefined>, input: NotifyInput): Promise<void> {
  const unique = [...new Set(userIds.filter((id): id is string => Boolean(id)))];
  await Promise.all(
    unique.map(async (userId) => {
      try {
        const row = await NotificationModel.create({ userId, ...input });
        emitToUser(userId, 'notification:new', {
          id: row.id,
          type: row.type,
          title: row.title,
          body: row.body,
          data: input.data ?? {},
          createdAt: row.createdAt,
        });
        await enqueueNotification({ userId, ...input });
      } catch (error) {
        logger.warn({ err: error, userId, type: input.type }, 'Notification failed');
      }
    }),
  );
}
