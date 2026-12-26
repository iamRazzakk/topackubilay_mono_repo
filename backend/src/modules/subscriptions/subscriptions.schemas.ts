import { z } from 'zod';
import { PackageAudience, PackageInterval } from '../../models/subscription.model.js';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

const durationMonths = z.union([z.literal(1), z.literal(3), z.literal(6), z.literal(12)]);

export const createPackageBody = z.object({
  packageId: z
    .string()
    .trim()
    .toLowerCase()
    .regex(/^[a-z0-9][a-z0-9-]{1,60}$/, 'packageId may only contain letters, digits and dashes')
    .optional(),
  name: z.string().trim().min(1).max(80),
  price: z.coerce.number().min(0).max(100_000),
  audience: z.enum(PackageAudience),
  interval: z.enum(PackageInterval).default('monthly'),
  durationMonths: z.coerce.number().pipe(durationMonths).default(1),
  features: z.array(z.string().trim().min(1).max(200)).max(30).default([]),
  isActive: z.boolean().default(true),
});
export type CreatePackageBody = z.infer<typeof createPackageBody>;

export const updatePackageBody = z
  .object({
    name: z.string().trim().min(1).max(80),
    price: z.coerce.number().min(0).max(100_000),
    audience: z.enum(PackageAudience),
    interval: z.enum(PackageInterval),
    durationMonths: z.coerce.number().pipe(durationMonths),
    features: z.array(z.string().trim().min(1).max(200)).max(30),
    isActive: z.boolean(),
  })
  .partial();
export type UpdatePackageBody = z.infer<typeof updatePackageBody>;

export const settingsBody = z.object({ enabled: z.boolean() });
export type SettingsBody = z.infer<typeof settingsBody>;

/** The package's id or its packageId slug. */
const packageRef = z.string().trim().min(1).max(80);

export const checkoutBody = z.object({ packageId: packageRef });
export type CheckoutBody = z.infer<typeof checkoutBody>;

export const checkoutSessionBody = z.object({
  packageId: packageRef,
  successUrl: z.string().url().optional(),
  cancelUrl: z.string().url().optional(),
});
export type CheckoutSessionBody = z.infer<typeof checkoutSessionBody>;

export const portalBody = z.object({ returnUrl: z.string().url().optional() });
export type PortalBody = z.infer<typeof portalBody>;

/** Admin subscribers list. `status` groups Stripe states: active = active + trialing. */
export const SubscriberStatusFilter = ['active', 'past_due', 'canceled', 'incomplete'] as const;
export const listSubscribersQuery = paginationQuery.extend({
  audience: z.enum(PackageAudience).optional(),
  packageId: objectIdSchema.optional(),
  status: z.enum(SubscriberStatusFilter).optional(),
});
export type ListSubscribersQuery = z.infer<typeof listSubscribersQuery>;
