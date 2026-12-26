import { z } from 'zod'

/** Matches createQuotationBody in backend/src/modules/quotations/quotations.schemas.ts. Messages are keys translated by Field. */
const euros = (requiredMessage: string) =>
  z
    .number({ error: requiredMessage })
    .min(0, 'conversations:validation.notNegative')
    .max(1_000_000, 'conversations:validation.amountMax')

export const quotationSchema = z.object({
  title: z.string().trim().max(160, 'conversations:validation.titleMax'),
  description: z.string().trim().max(2000, 'conversations:validation.descriptionMax'),
  laborHours: z
    .number({ error: 'conversations:validation.laborHoursRequired' })
    .min(0, 'conversations:validation.notNegative')
    .max(10_000, 'conversations:validation.laborHoursMax'),
  hourlyRate: euros('conversations:validation.hourlyRateRequired'),
  partsPrice: euros('conversations:validation.partsPriceRequired'),
  materialCost: euros('conversations:validation.materialCostRequired'),
  vatRate: z.union([z.literal(6), z.literal(21)], { error: 'conversations:validation.vatRate' }),
})
export type QuotationValues = z.infer<typeof quotationSchema>
