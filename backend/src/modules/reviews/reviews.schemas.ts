import { z } from 'zod';
import { AppealCategory, AppealStatus, ReviewTargetType } from '../../models/review.model.js';
import { objectIdSchema, paginationQuery } from '../../shared/http.js';

export const pageQuery = paginationQuery;
export type PageQuery = z.infer<typeof pageQuery>;

export const targetReviewsQuery = paginationQuery.extend({
  targetType: z.enum(ReviewTargetType),
  targetId: objectIdSchema,
});
export type TargetReviewsQuery = z.infer<typeof targetReviewsQuery>;

export const appealsQuery = paginationQuery.extend({ status: z.enum(AppealStatus).optional() });
export type AppealsQuery = z.infer<typeof appealsQuery>;

export const createReviewBody = z.object({
  jobId: objectIdSchema,
  rating: z.number().int().min(1).max(5),
  text: z.string().trim().max(2000).optional(),
});
export type CreateReviewBody = z.infer<typeof createReviewBody>;

export const createAppealBody = z.object({
  category: z.enum(AppealCategory),
  description: z.string().trim().max(2000).optional(),
});
export type CreateAppealBody = z.infer<typeof createAppealBody>;

export const resolveAppealBody = z.object({ decision: z.enum(['remove_review', 'dismiss']) });
export type ResolveAppealBody = z.infer<typeof resolveAppealBody>;
