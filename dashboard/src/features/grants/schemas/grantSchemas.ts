import { z } from 'zod'

export const grantFormSchema = z.object({
  title: z.string().trim().min(1, 'grants:validation.titleRequired').max(120, 'grants:validation.titleMax'),
  amount: z
    .number({ error: 'grants:validation.amountRequired' })
    .min(0, 'grants:validation.amountNegative')
    .max(10_000_000, 'grants:validation.amountTooHigh'),
  category: z.enum(['all', 'brussels', 'flanders', 'wallonia']),
  subtitle: z.string().trim().max(200, 'grants:validation.subtitleMax'),
  subsidyFor: z.string().trim().max(80, 'grants:validation.subsidyForMax'),
  learnMoreUrl: z.union([z.literal(''), z.url('grants:validation.urlInvalid').max(500, 'grants:validation.urlMax')]),
})
export type GrantFormValues = z.infer<typeof grantFormSchema>
