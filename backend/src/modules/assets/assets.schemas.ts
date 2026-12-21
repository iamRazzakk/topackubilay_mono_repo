import { z } from 'zod';
import { AssetKind } from '../../models/asset.model.js';
import { Urgency } from '../../models/shared.js';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

const assetFields = {
  name: z.string().trim().min(1).max(120),
  categoryId: objectIdSchema.nullable(),
  kind: z.enum(AssetKind),
  month: z.coerce.number().int().min(1).max(12).nullable(),
  day: z.coerce.number().int().min(1).max(31).nullable(),
  urgency: z.enum(Urgency),
  description: z.string().trim().max(2000),
  imageKeys: z.array(z.string().trim().min(1).max(500)).max(10),
  address: z.string().trim().max(300),
  latitude: z.coerce.number().min(-90).max(90),
  longitude: z.coerce.number().min(-180).max(180),
};

const bothOrNeither = (body: { latitude?: number; longitude?: number }) => (body.latitude === undefined) === (body.longitude === undefined);
const coordinatesMessage = { message: 'latitude and longitude must be sent together', path: ['latitude'] };

export const createAssetBody = z
  .object({
    name: assetFields.name,
    categoryId: assetFields.categoryId.optional(),
    kind: assetFields.kind.default('annual_recurring'),
    month: assetFields.month.optional(),
    day: assetFields.day.optional(),
    urgency: assetFields.urgency.default('medium'),
    description: assetFields.description.optional(),
    imageKeys: assetFields.imageKeys.default([]),
    address: assetFields.address.optional(),
    latitude: assetFields.latitude.optional(),
    longitude: assetFields.longitude.optional(),
  })
  .refine(bothOrNeither, coordinatesMessage);
export type CreateAssetBody = z.infer<typeof createAssetBody>;

export const updateAssetBody = z
  .object({
    name: assetFields.name.optional(),
    categoryId: assetFields.categoryId.optional(),
    kind: assetFields.kind.optional(),
    month: assetFields.month.optional(),
    day: assetFields.day.optional(),
    urgency: assetFields.urgency.optional(),
    description: assetFields.description.optional(),
    imageKeys: assetFields.imageKeys.optional(),
    address: assetFields.address.optional(),
    latitude: assetFields.latitude.optional(),
    longitude: assetFields.longitude.optional(),
    status: z.enum(['open', 'closed']).optional(),
  })
  .refine(bothOrNeither, coordinatesMessage);
export type UpdateAssetBody = z.infer<typeof updateAssetBody>;

export const listAssetsQuery = paginationQuery.extend({
  status: z.enum(['open', 'in_progress', 'closed']).optional(),
  kind: z.enum(AssetKind).optional(),
});
export type ListAssetsQuery = z.infer<typeof listAssetsQuery>;

export const opportunitiesQuery = paginationQuery.extend({
  kind: z.enum(['all', ...AssetKind]).default('all'),
});
export type OpportunitiesQuery = z.infer<typeof opportunitiesQuery>;

export const assetIdParams = z.object({ assetId: objectIdSchema });
