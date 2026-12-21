import { z } from 'zod'

/** Matches createQuotationBody in backend/src/modules/quotations/quotations.schemas.ts. */
const euros = (label: string) =>
  z
    .number({ error: `Enter the ${label} (0 if none)` })
    .min(0, 'Cannot be negative')
    .max(1_000_000, 'At most €1,000,000')

export const quotationSchema = z.object({
  title: z.string().trim().max(160, 'At most 160 characters'),
  description: z.string().trim().max(2000, 'At most 2000 characters'),
  laborHours: z.number({ error: 'Enter the labour hours' }).min(0, 'Cannot be negative').max(10_000, 'At most 10,000 hours'),
  hourlyRate: euros('hourly rate'),
  partsPrice: euros('parts price'),
  materialCost: euros('material cost'),
  vatRate: z.union([z.literal(6), z.literal(21)], { error: 'Choose 6% or 21%' }),
})
export type QuotationValues = z.infer<typeof quotationSchema>
