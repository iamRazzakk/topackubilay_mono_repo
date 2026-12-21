import { z } from 'zod';
import { GrantRegion } from '../../models/catalog.model.js';

const storageKey = z.string().trim().max(300);

export const createCategoryBody = z.object({
  name: z.string().trim().min(1).max(80),
  iconKey: storageKey.optional(),
  startingRate: z.number().min(0).max(100_000).optional(),
  sortOrder: z.number().int().min(0).max(10_000).optional(),
  isActive: z.boolean().optional(),
});
export type CreateCategoryBody = z.infer<typeof createCategoryBody>;

export const updateCategoryBody = z.object({
  name: z.string().trim().min(1).max(80).optional(),
  iconKey: storageKey.nullable().optional(),
  startingRate: z.number().min(0).max(100_000).nullable().optional(),
  sortOrder: z.number().int().min(0).max(10_000).optional(),
  isActive: z.boolean().optional(),
});
export type UpdateCategoryBody = z.infer<typeof updateCategoryBody>;

export const listCategoriesQuery = z.object({
  includeInactive: z
    .enum(['true', 'false'])
    .optional()
    .transform((value) => value === 'true'),
});

export const listGrantsQuery = z.object({ category: z.enum(GrantRegion).optional() });
export type ListGrantsQuery = z.infer<typeof listGrantsQuery>;

export const createGrantBody = z.object({
  amount: z.number().min(0).max(10_000_000),
  title: z.string().trim().min(1).max(120),
  subtitle: z.string().trim().max(200).optional(),
  learnMoreUrl: z.url().max(500).optional(),
  category: z.enum(GrantRegion).default('all'),
  subsidyFor: z.string().trim().max(80).optional(),
});
export type CreateGrantBody = z.infer<typeof createGrantBody>;

export const updateGrantBody = z.object({
  amount: z.number().min(0).max(10_000_000).optional(),
  title: z.string().trim().min(1).max(120).optional(),
  subtitle: z.string().trim().max(200).optional(),
  learnMoreUrl: z.url().max(500).or(z.literal('')).optional(),
  category: z.enum(GrantRegion).optional(),
  subsidyFor: z.string().trim().max(80).optional(),
});
export type UpdateGrantBody = z.infer<typeof updateGrantBody>;
