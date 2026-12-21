import { z } from 'zod';
import { objectIdSchema } from '../../shared/http.js';

export const markReadBody = z.object({
  ids: z.array(objectIdSchema).max(500).optional(),
});
export type MarkReadBody = z.infer<typeof markReadBody>;

export const registerDeviceBody = z.object({
  token: z.string().trim().min(10).max(4096),
  platform: z.enum(['android', 'ios', 'web']),
});
export type RegisterDeviceBody = z.infer<typeof registerDeviceBody>;

export const deviceTokenParams = z.object({
  token: z.string().trim().min(1).max(4096),
});
