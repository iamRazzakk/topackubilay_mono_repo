import { redis } from '../../infra/cache/redis.js';
import { AssetModel } from '../../models/asset.model.js';
import { SubscriptionModel, SubscriptionPackageModel } from '../../models/subscription.model.js';
import { forbidden, tooMany } from '../../shared/errors.js';
import { getSetting } from '../settings/platformSettings.js';

/**
 * Free-tier limits (placeholders until the client decides, see HLD §18 Q5).
 * Premium = an active / trialing subscription on a paid package.
 */
export const FREE_ASSET_LIMIT = 3;
export const FREE_DAILY_MESSAGE_LIMIT = 20;
const MESSAGE_COUNTER_TTL_SECONDS = 26 * 3600;

const ACTIVE_STATUSES = ['active', 'trialing'];

export async function hasPremium(userId: string): Promise<boolean> {
  const subscriptions = await SubscriptionModel.find({ userId, status: { $in: ACTIVE_STATUSES } })
    .select('packageId currentPeriodEnd')
    .lean();
  if (!subscriptions.length) return false;
  const packageIds = subscriptions.map((subscription) => subscription.packageId);
  const paid = await SubscriptionPackageModel.exists({ _id: { $in: packageIds }, priceCents: { $gt: 0 } });
  return Boolean(paid);
}

/** True when limits apply to this user (subscriptions enabled and not premium). */
async function isLimited(userId: string): Promise<boolean> {
  if (!(await getSetting('subscriptions.enabled'))) return false;
  return !(await hasPremium(userId));
}

/** Free customers may keep at most FREE_ASSET_LIMIT assets (403 otherwise). */
export async function assertCanCreateAsset(userId: string): Promise<void> {
  if (!(await isLimited(userId))) return;
  const count = await AssetModel.countDocuments({ customerId: userId, deletedAt: null });
  if (count >= FREE_ASSET_LIMIT) {
    throw forbidden(`Free accounts can register up to ${FREE_ASSET_LIMIT} assets. Upgrade to Premium to add more.`);
  }
}

const utcDay = (date = new Date()) => date.toISOString().slice(0, 10);

/** Free customers may send FREE_DAILY_MESSAGE_LIMIT messages per UTC day (429 otherwise). Counts the message. */
export async function assertCanSendMessage(userId: string): Promise<void> {
  if (!(await isLimited(userId))) return;
  const key = `quota:msg:${userId}:${utcDay()}`;
  const count = await redis.incr(key);
  if (count === 1) await redis.expire(key, MESSAGE_COUNTER_TTL_SECONDS);
  if (count > FREE_DAILY_MESSAGE_LIMIT) {
    await redis.decr(key);
    throw tooMany(`Free accounts can send up to ${FREE_DAILY_MESSAGE_LIMIT} messages per day. Upgrade to Premium for unlimited chat.`);
  }
}
