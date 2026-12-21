import { z } from 'zod'

export const packageFormSchema = z.object({
  name: z.string().trim().min(1, 'Enter a package name').max(80, 'Use at most 80 characters'),
  price: z
    .number({ error: 'Enter a price' })
    .min(0, 'The price cannot be negative')
    .max(100_000, 'The price is too high'),
  audience: z.enum(['customer', 'technician', 'company'], { error: 'Choose who can buy it' }),
  interval: z.enum(['monthly', 'yearly']),
  durationMonths: z.enum(['1', '3', '6', '12']),
  features: z
    .array(z.object({ value: z.string().trim().min(1, 'Enter the feature or remove the row').max(200, 'Use at most 200 characters') }))
    .max(30, 'Add at most 30 features'),
  isActive: z.boolean(),
})
export type PackageFormValues = z.infer<typeof packageFormSchema>
