import { z } from 'zod'

export const costsFormSchema = z
  .object({
    items: z.array(
      z.object({
        label: z
          .string()
          .trim()
          .min(1, 'Enter a name')
          .max(80, 'Use at most 80 characters')
          .refine((label) => label.toLowerCase() !== 'total', 'This name is reserved'),
        amount: z.number({ error: 'Enter an amount' }).min(0, 'The amount cannot be negative'),
      }),
    ),
  })
  .superRefine((values, context) => {
    const seen = new Set<string>()
    values.items.forEach((item, index) => {
      const key = item.label.trim().toLowerCase()
      if (seen.has(key)) context.addIssue({ code: 'custom', message: 'This name is already used', path: ['items', index, 'label'] })
      seen.add(key)
    })
  })
export type CostsFormValues = z.infer<typeof costsFormSchema>
