import { env } from '../../config/env.js';
import { cached, invalidate } from '../../infra/cache/cache.js';
import { SettingModel } from '../../models/catalog.model.js';

/** Platform settings with defaults; stored as key/value rows and cached 60 s. */
export interface PlatformSettings {
  'subscriptions.enabled': boolean;
  'escrow.autoReleaseHours': number;
  'escrow.maxRevisions': number;
  'commission.bps': number;
}

export const settingDefaults: PlatformSettings = {
  'subscriptions.enabled': true,
  'escrow.autoReleaseHours': 72,
  'escrow.maxRevisions': 3,
  'commission.bps': env.PLATFORM_COMMISSION_BPS,
};

const CACHE_KEY = 'settings:platform';

export async function getPlatformSettings(): Promise<PlatformSettings> {
  return cached(CACHE_KEY, 60, async () => {
    const rows = await SettingModel.find({ key: { $in: Object.keys(settingDefaults) } }).lean();
    const values = { ...settingDefaults } as Record<string, unknown>;
    for (const row of rows) values[row.key] = row.value;
    return values as unknown as PlatformSettings;
  });
}

export async function getSetting<K extends keyof PlatformSettings>(key: K): Promise<PlatformSettings[K]> {
  return (await getPlatformSettings())[key];
}

export async function updatePlatformSettings(patch: Partial<PlatformSettings>): Promise<PlatformSettings> {
  await Promise.all(
    Object.entries(patch)
      .filter(([, value]) => value !== undefined)
      .map(([key, value]) => SettingModel.updateOne({ key }, { $set: { value } }, { upsert: true })),
  );
  await invalidate(CACHE_KEY);
  return getPlatformSettings();
}

/** Free-form settings (e.g. costs.summary). */
export async function getRawSetting<T>(key: string, fallback: T): Promise<T> {
  const row = await SettingModel.findOne({ key }).lean();
  return (row?.value as T | undefined) ?? fallback;
}

export async function setRawSetting<T>(key: string, value: T): Promise<T> {
  await SettingModel.updateOne({ key }, { $set: { value } }, { upsert: true });
  return value;
}
