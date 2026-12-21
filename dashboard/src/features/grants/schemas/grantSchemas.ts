import { z } from 'zod'

export const grantFormSchema = z.object({
  title: z.string().trim().min(1, 'Enter a title').max(120, 'Use at most 120 characters'),
  amount: z
    .number({ error: 'Enter an amount' })
    .min(0, 'The amount cannot be negative')
    .max(10_000_000, 'The amount is too high'),
  category: z.enum(['all', 'brussels', 'flanders', 'wallonia']),
  subtitle: z.string().trim().max(200, 'Use at most 200 characters'),
  subsidyFor: z.string().trim().max(80, 'Use at most 80 characters'),
  learnMoreUrl: z.union([z.literal(''), z.url('Enter a full link, e.g. https://…').max(500, 'Use at most 500 characters')]),
})
export type GrantFormValues = z.infer<typeof grantFormSchema>
