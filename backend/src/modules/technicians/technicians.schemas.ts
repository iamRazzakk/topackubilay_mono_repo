import { z } from 'zod';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

const hour = z.string().trim().regex(/^([01]\d|2[0-3]):[0-5]\d$/, 'Use HH:MM');

export const listTechniciansQuery = paginationQuery.extend({
  status: z.enum(['active', 'blocked', 'pending', 'rejected']).optional(),
});
export type ListTechniciansQuery = z.infer<typeof listTechniciansQuery>;

export const rejectBody = z.object({ reason: z.string().trim().min(1, 'A reason is required').max(1000) });
export type RejectBody = z.infer<typeof rejectBody>;

export const operationsBody = z
  .object({
    openHour: hour.optional(),
    closeHour: hour.optional(),
    dispatchZoneKm: z.number().min(1).max(300).optional(),
    routeOpportunitiesEnabled: z.boolean().optional(),
    latitude: z.number().min(-90).max(90).optional(),
    longitude: z.number().min(-180).max(180).optional(),
  })
  .refine((body) => (body.latitude === undefined) === (body.longitude === undefined), {
    message: 'latitude and longitude must be sent together',
    path: ['latitude'],
  });
export type OperationsBody = z.infer<typeof operationsBody>;

export const categoriesBody = z.object({ categoryIds: z.array(objectIdSchema).max(50) });
export type CategoriesBody = z.infer<typeof categoriesBody>;

export const serviceBody = z.object({
  name: z.string().trim().min(1).max(80),
  price: z.number().min(0).max(100_000),
  level: z.enum(['regular', 'emergency']).default('regular'),
  categoryId: objectIdSchema.nullable().optional(),
});
export type ServiceBody = z.infer<typeof serviceBody>;

export const updateServiceBody = z.object({
  name: z.string().trim().min(1).max(80).optional(),
  price: z.number().min(0).max(100_000).optional(),
  level: z.enum(['regular', 'emergency']).optional(),
  categoryId: objectIdSchema.nullable().optional(),
});
export type UpdateServiceBody = z.infer<typeof updateServiceBody>;

export const serviceParams = z.object({ serviceId: objectIdSchema });

export const verificationBody = z
  .object({
    vatNumber: z.string().trim().max(40).optional(),
    cbeDocumentKey: z.string().trim().min(3).max(300).optional(),
    cbeDocumentName: z.string().trim().min(1).max(200).optional(),
  })
  .refine((body) => body.cbeDocumentName === undefined || body.cbeDocumentKey !== undefined, {
    message: 'cbeDocumentKey is required with cbeDocumentName',
    path: ['cbeDocumentKey'],
  });
export type VerificationBody = z.infer<typeof verificationBody>;

// ---------------------------------------------------------------- artisans directory

export const artisanTypeParams = z.object({ type: z.enum(['technician', 'company']), id: objectIdSchema });
export type ArtisanTypeParams = z.infer<typeof artisanTypeParams>;

export const listArtisansQuery = paginationQuery.extend({
  lat: z.coerce.number().min(-90).max(90).optional(),
  lng: z.coerce.number().min(-180).max(180).optional(),
  categoryId: objectIdSchema.optional(),
  type: z.enum(['technician', 'company']).optional(),
});
export type ListArtisansQuery = z.infer<typeof listArtisansQuery>;

export const artisanDistanceQuery = z.object({
  lat: z.coerce.number().min(-90).max(90).optional(),
  lng: z.coerce.number().min(-180).max(180).optional(),
});
export type ArtisanDistanceQuery = z.infer<typeof artisanDistanceQuery>;

export const projectsQuery = z.object({
  page: z.coerce.number().int().min(1).default(1),
  limit: z.coerce.number().int().min(1).max(100).default(10),
});
export type ProjectsQuery = z.infer<typeof projectsQuery>;
