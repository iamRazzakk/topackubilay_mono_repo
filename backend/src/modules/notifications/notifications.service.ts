import { DeviceTokenModel, NotificationModel } from '../../models/notification.model.js';
import { notFound } from '../../shared/errors.js';
import { paginate, type Page } from '../../shared/http.js';

type NotificationRow = InstanceType<typeof NotificationModel>;

function dataOf(data: unknown): Record<string, string> {
  if (!data) return {};
  if (data instanceof Map) return Object.fromEntries(data as Map<string, string>);
  return { ...(data as Record<string, string>) };
}

export function toPublicNotification(row: NotificationRow) {
  return {
    id: row.id as string,
    type: row.type,
    title: row.title,
    body: row.body ?? '',
    data: dataOf(row.data),
    isRead: Boolean(row.readAt),
    createdAt: row.createdAt,
  };
}
export type PublicNotification = ReturnType<typeof toPublicNotification>;

export function unreadCount(userId: string): Promise<number> {
  return NotificationModel.countDocuments({ userId, readAt: null });
}

export async function listNotifications(
  userId: string,
  options: { page: number; limit: number },
): Promise<Page<PublicNotification> & { unreadCount: number }> {
  const [page, unread] = await Promise.all([
    paginate<NotificationRow, PublicNotification>(NotificationModel, { userId }, options, toPublicNotification),
    unreadCount(userId),
  ]);
  return { ...page, unreadCount: unread };
}

/** Marks the given notifications (or all) as read. */
export async function markNotificationsRead(userId: string, ids?: string[]) {
  const filter: Record<string, unknown> = { userId, readAt: null };
  if (ids?.length) filter._id = { $in: ids };
  const result = await NotificationModel.updateMany(filter, { $set: { readAt: new Date() } });
  return { updated: result.modifiedCount, unreadCount: await unreadCount(userId) };
}

export async function deleteNotification(userId: string, id: string) {
  const result = await NotificationModel.deleteOne({ _id: id, userId });
  if (!result.deletedCount) throw notFound('Notification not found');
  return { id, unreadCount: await unreadCount(userId) };
}

/** Upserts a push token for the user; returns created=true when the token is new. */
export async function registerDevice(userId: string, token: string, platform: 'android' | 'ios' | 'web') {
  const existing = await DeviceTokenModel.findOne({ token });
  if (existing) {
    existing.set({ userId, platform });
    await existing.save();
    return { device: { id: existing.id as string, token, platform }, created: false };
  }
  try {
    const device = await DeviceTokenModel.create({ userId, token, platform });
    return { device: { id: device.id as string, token, platform }, created: true };
  } catch (error) {
    // Concurrent registration of the same token.
    if ((error as { code?: number }).code !== 11000) throw error;
    const device = await DeviceTokenModel.findOneAndUpdate({ token }, { $set: { userId, platform } }, { new: true });
    return { device: { id: String(device?._id ?? ''), token, platform }, created: false };
  }
}

export async function removeDevice(userId: string, token: string) {
  await DeviceTokenModel.deleteOne({ token, userId });
  return { token };
}
