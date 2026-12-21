import { z } from 'zod';
import { paginationQuery } from '../../shared/http.js';
import { QuotationStatus } from '../../models/quotation.model.js';

const euros = z.coerce.number().min(0).max(1_000_000);

export const createQuotationBody = z.object({
  title: z.string().trim().min(1).max(160).optional(),
  description: z.string().trim().max(2000).optional(),
  laborHours: z.coerce.number().min(0).max(10_000),
  hourlyRate: euros,
  partsPrice: euros.default(0),
  materialCost: euros.default(0),
  vatRate: z.coerce.number().refine((value) => value === 6 || value === 21, 'VAT rate must be 6 or 21'),
});
export type CreateQuotationBody = z.infer<typeof createQuotationBody>;

export const listQuotationsQuery = paginationQuery.extend({
  status: z.enum(QuotationStatus).optional(),
});
export type ListQuotationsQuery = z.infer<typeof listQuotationsQuery>;
