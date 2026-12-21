import { z } from 'zod';
import { paginationQuery } from '../../shared/http.js';
import { PayoutStatus } from '../../models/finance.model.js';

export const payoutsQuery = paginationQuery.extend({
  status: z.enum(PayoutStatus).optional(),
});
export type PayoutsQuery = z.infer<typeof payoutsQuery>;
