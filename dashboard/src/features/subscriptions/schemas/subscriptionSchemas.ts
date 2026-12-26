import { z } from 'zod'

export const packageFormSchema = z.object({
  name: z.string().trim().min(1, 'subscriptions:validation.nameRequired').max(80, 'subscriptions:validation.nameMax'),
  price: z
    .number({ error: 'subscriptions:validation.priceRequired' })
    .min(0, 'subscriptions:validation.priceNegative')
    .max(100_000, 'subscriptions:validation.priceTooHigh'),
  audience: z.enum(['customer', 'technician', 'company'], { error: 'subscriptions:validation.audienceRequired' }),
  interval: z.enum(['monthly', 'yearly']),
  durationMonths: z.enum(['1', '3', '6', '12']),
  features: z
    .array(
      z.object({
        value: z.string().trim().min(1, 'subscriptions:validation.featureRequired').max(200, 'subscriptions:validation.featureMax'),
      }),
    )
    .max(30, 'subscriptions:validation.featuresMax'),
  isActive: z.boolean(),
})
export type PackageFormValues = z.infer<typeof packageFormSchema>
