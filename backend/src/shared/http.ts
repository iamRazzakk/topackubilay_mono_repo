import type { Response } from 'express';
import type { Model } from 'mongoose';
import { z } from 'zod';

/** Standard envelope: { success, message, data }. */
export function ok<T>(response: Response, data: T, message = 'OK', status = 200): void {
  response.status(status).json({ success: true, message, data });
}

export function created<T>(response: Response, data: T, message = 'Created'): void {
  ok(response, data, message, 201);
}

export const paginationQuery = z.object({
  page: z.coerce.number().int().min(1).default(1),
  limit: z.coerce.number().int().min(1).max(100).default(10),
  search: z.string().trim().max(100).optional(),
});
export type PaginationQuery = z.infer<typeof paginationQuery>;

export interface PageMeta {
  page: number;
  limit: number;
  total: number;
  totalPages: number;
}

export interface Page<T> {
  items: T[];
  meta: PageMeta;
}

export function pageMeta(page: number, limit: number, total: number): PageMeta {
  return { page, limit, total, totalPages: Math.max(1, Math.ceil(total / limit)) };
}

export function toPage<T>(items: T[], page: number, limit: number, total: number): Page<T> {
  return { items, meta: pageMeta(page, limit, total) };
}

/** Escapes user text for use inside a RegExp (search boxes). */
export function escapeRegex(value: string): string {
  return value.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

export function searchRegex(value?: string): RegExp | undefined {
  return value ? new RegExp(escapeRegex(value), 'i') : undefined;
}

/**
 * Offset pagination over a model. `map` turns each hydrated document into its public shape
 * (may be async, e.g. to resolve names).
 */
export async function paginate<TDoc, TOut>(
  model: Model<any>,
  filter: Record<string, unknown>,
  options: { page: number; limit: number; sort?: Record<string, 1 | -1> },
  map: (doc: TDoc) => TOut | Promise<TOut>,
): Promise<Page<TOut>> {
  const { page, limit } = options;
  const [docs, total] = await Promise.all([
    model
      .find(filter)
      .sort(options.sort ?? { createdAt: -1 })
      .skip((page - 1) * limit)
      .limit(limit),
    model.countDocuments(filter),
  ]);
  const items = await Promise.all((docs as TDoc[]).map((doc) => map(doc)));
  return toPage(items, page, limit, total);
}

export const objectIdSchema = z.string().regex(/^[a-f0-9]{24}$/i, 'Invalid id');
export const idParams = z.object({ id: objectIdSchema });
