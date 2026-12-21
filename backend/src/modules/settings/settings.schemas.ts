import { z } from 'zod';
import { ContentType } from '../../models/catalog.model.js';

export const contentParams = z.object({ type: z.enum(ContentType) });

export const contentBody = z.object({ content: z.string().max(200_000) });

const autoReleaseHours = z.number().int().min(1).max(24 * 30);
const maxRevisions = z.number().int().min(0).max(10);
const commissionBps = z.number().int().min(0).max(5_000);

/** Accepts the stored dotted keys and camelCase aliases. */
export const platformSettingsBody = z
  .object({
    'subscriptions.enabled': z.boolean(),
    'escrow.autoReleaseHours': autoReleaseHours,
    'escrow.maxRevisions': maxRevisions,
    'commission.bps': commissionBps,
    subscriptionsEnabled: z.boolean(),
    autoReleaseHours,
    maxRevisions,
    commissionBps,
  })
  .partial()
  .strict();
export type PlatformSettingsBody = z.infer<typeof platformSettingsBody>;
