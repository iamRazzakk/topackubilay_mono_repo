import { SiteContentModel } from '../../models/catalog.model.js';
import { sanitizeRichText } from '../../shared/utils/sanitize.js';
import { getPlatformSettings, updatePlatformSettings, type PlatformSettings } from './platformSettings.js';
import type { PlatformSettingsBody } from './settings.schemas.js';

type ContentKind = 'terms' | 'privacy' | 'about';

export async function getContent(type: ContentKind) {
  const doc = await SiteContentModel.findOne({ type }).lean();
  return { type, content: doc?.content ?? '', updatedAt: doc?.updatedAt ?? null };
}

export async function saveContent(type: ContentKind, content: string, userId: string) {
  const doc = await SiteContentModel.findOneAndUpdate(
    { type },
    { $set: { content: sanitizeRichText(content), updatedBy: userId } },
    { upsert: true, new: true, setDefaultsOnInsert: true },
  ).lean();
  return { type, content: doc?.content ?? '', updatedAt: doc?.updatedAt ?? new Date() };
}

export function getSettings(): Promise<PlatformSettings> {
  return getPlatformSettings();
}

export function updateSettings(input: PlatformSettingsBody): Promise<PlatformSettings> {
  const patch: Partial<PlatformSettings> = {};
  const enabled = input['subscriptions.enabled'] ?? input.subscriptionsEnabled;
  const hours = input['escrow.autoReleaseHours'] ?? input.autoReleaseHours;
  const revisions = input['escrow.maxRevisions'] ?? input.maxRevisions;
  const bps = input['commission.bps'] ?? input.commissionBps;
  if (enabled !== undefined) patch['subscriptions.enabled'] = enabled;
  if (hours !== undefined) patch['escrow.autoReleaseHours'] = hours;
  if (revisions !== undefined) patch['escrow.maxRevisions'] = revisions;
  if (bps !== undefined) patch['commission.bps'] = bps;
  return updatePlatformSettings(patch);
}
