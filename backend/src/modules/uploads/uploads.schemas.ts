import { z } from 'zod';
import { UploadPurposes } from './uploads.service.js';

export const presignBody = z.object({
  purpose: z.enum(UploadPurposes),
  contentType: z.string().trim().toLowerCase().min(3).max(100),
  size: z.coerce.number().int().positive(),
  fileName: z.string().trim().min(1).max(200),
});
export type PresignBody = z.infer<typeof presignBody>;

export const fileUrlQuery = z.object({
  key: z.string().trim().min(3).max(300),
});
export type FileUrlQuery = z.infer<typeof fileUrlQuery>;
