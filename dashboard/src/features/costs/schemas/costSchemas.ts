import { z } from 'zod'

export const costsFormSchema = z
  .object({
    items: z.array(
      z.object({
        label: z
          .string()
          .trim()
          .min(1, 'costs:validation.nameRequired')
          .max(80, 'costs:validation.nameMax')
          .refine((label) => label.toLowerCase() !== 'total', 'costs:validation.nameReserved'),
        amount: z.number({ error: 'costs:validation.amountRequired' }).min(0, 'costs:validation.amountNegative'),
      }),
    ),
  })
  .superRefine((values, context) => {
    const seen = new Set<string>()
    values.items.forEach((item, index) => {
      const key = item.label.trim().toLowerCase()
      if (seen.has(key)) context.addIssue({ code: 'custom', message: 'costs:validation.nameTaken', path: ['items', index, 'label'] })
      seen.add(key)
    })
  })
export type CostsFormValues = z.infer<typeof costsFormSchema>
