import { z } from 'zod'

const optionalNumber = (schema: z.ZodNumber) =>
  z.preprocess((value) => (value === '' || value === null || value === undefined || Number.isNaN(value) ? undefined : Number(value)), schema.optional())

export const serviceCategorySchema = z.object({
  name: z.string().trim().min(1, 'Enter a category name').max(80, 'Use 80 characters or less'),
  startingRate: optionalNumber(z.number({ message: 'Enter a number' }).min(0, 'The rate cannot be negative').max(100_000)),
  sortOrder: optionalNumber(z.number({ message: 'Enter a whole number' }).int('Enter a whole number').min(0).max(10_000)),
  isActive: z.boolean(),
})
export type ServiceCategoryInput = z.input<typeof serviceCategorySchema>
export type ServiceCategoryValues = z.output<typeof serviceCategorySchema>
