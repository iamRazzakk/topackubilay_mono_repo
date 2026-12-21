import { logger } from '../../config/logger.js';
import { AssetModel } from '../../models/asset.model.js';
import { notifyUsers } from '../notifications/notify.js';

const DAY_MS = 24 * 3600 * 1000;
const REMIND_WITHIN_DAYS = 7;
const REMIND_EVERY_DAYS = 6;

const startOfUtcDay = (date: Date) => new Date(Date.UTC(date.getUTCFullYear(), date.getUTCMonth(), date.getUTCDate()));

/**
 * Daily (worker cron): reminds customers of annual inspections due within 7 days
 * (at most once every 6 days per asset) and rolls past inspection dates forward a year.
 * Idempotent: each reminder is claimed with a conditional update first.
 */
export async function runInspectionReminders(): Promise<void> {
  const now = new Date();
  const today = startOfUtcDay(now);
  const base: Record<string, unknown> = { kind: 'annual_recurring', deletedAt: null };

  // 1. Roll past inspection dates forward.
  const pastFilter: Record<string, unknown> = { ...base, nextInspectionAt: { $lt: today } };
  const past = await AssetModel.find(pastFilter);
  for (const asset of past) {
    const current = asset.nextInspectionAt;
    if (!current) continue;
    const next = new Date(current);
    while (next < today) next.setUTCFullYear(next.getUTCFullYear() + 1);
    const rollFilter: Record<string, unknown> = { _id: asset._id, nextInspectionAt: current };
    await AssetModel.updateOne(rollFilter, { $set: { nextInspectionAt: next } });
  }

  // 2. Remind upcoming inspections.
  const horizon = new Date(now.getTime() + REMIND_WITHIN_DAYS * DAY_MS);
  const remindedBefore = new Date(now.getTime() - REMIND_EVERY_DAYS * DAY_MS);
  const dueFilter: Record<string, unknown> = {
    ...base,
    status: { $ne: 'closed' },
    nextInspectionAt: { $gte: today, $lte: horizon },
    $or: [{ lastReminderAt: null }, { lastReminderAt: { $lt: remindedBefore } }],
  };
  const due = await AssetModel.find(dueFilter).select('customerId name nextInspectionAt').lean();
  let sent = 0;
  for (const asset of due) {
    const claimFilter: Record<string, unknown> = { ...dueFilter, _id: asset._id };
    const claimed = await AssetModel.updateOne(claimFilter, { $set: { lastReminderAt: now } });
    if (!claimed.modifiedCount) continue; // another worker took it
    const date = asset.nextInspectionAt ? asset.nextInspectionAt.toISOString().slice(0, 10) : '';
    await notifyUsers([String(asset.customerId)], {
      type: 'asset.inspection_reminder',
      title: 'Inspection coming up',
      body: `${asset.name}: annual inspection due on ${date}. Find a technician in the app.`,
      data: { assetId: String(asset._id), date },
    });
    sent += 1;
  }
  if (past.length || sent) logger.info({ rolled: past.length, reminded: sent }, 'Inspection reminders done');
}
