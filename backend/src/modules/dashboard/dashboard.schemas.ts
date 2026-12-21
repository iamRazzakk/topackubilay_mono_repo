import { z } from 'zod';

export const revenueQuery = z.object({ period: z.enum(['weekly', 'monthly', 'yearly']).default('weekly') });
export type RevenueQuery = z.infer<typeof revenueQuery>;

/** Free-form cost breakdown (Hosting, DB, API, ...): validated loosely. */
export const costsBody = z.record(z.string().max(80), z.unknown());
