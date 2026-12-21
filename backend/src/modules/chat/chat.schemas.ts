import { z } from 'zod';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

export const startConversationBody = z.object({
  customerId: objectIdSchema.optional(),
  providerType: z.enum(['technician', 'company']).optional(),
  providerId: objectIdSchema.optional(),
  assetId: objectIdSchema.optional(),
});
export type StartConversationBody = z.infer<typeof startConversationBody>;

export const listConversationsQuery = paginationQuery.extend({
  limit: z.coerce.number().int().min(1).max(100).default(20),
});
export type ListConversationsQuery = z.infer<typeof listConversationsQuery>;

export const messagesQuery = z.object({
  before: objectIdSchema.optional(),
  limit: z.coerce.number().int().min(1).max(100).default(30),
});
export type MessagesQuery = z.infer<typeof messagesQuery>;

export const sendMessageBody = z
  .object({
    text: z.string().trim().max(2000).optional(),
    attachments: z
      .array(
        z.object({
          key: z.string().trim().min(1).max(500),
          name: z.string().trim().max(200).optional(),
          contentType: z.string().trim().max(120).optional(),
        }),
      )
      .max(10)
      .optional(),
  })
  .refine((body) => Boolean(body.text) || Boolean(body.attachments?.length), { message: 'A message needs text or an attachment', path: ['text'] });
export type SendMessageBody = z.infer<typeof sendMessageBody>;

export const quotationParams = z.object({ id: objectIdSchema, quotationId: objectIdSchema });
