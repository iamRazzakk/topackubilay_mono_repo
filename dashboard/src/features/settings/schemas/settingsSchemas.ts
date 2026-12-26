import { z } from 'zod'

const optionalNumber = (schema: z.ZodNumber) =>
  z.preprocess((value) => (value === '' || value === null || value === undefined || Number.isNaN(value) ? undefined : Number(value)), schema.optional())

export const serviceCategorySchema = z.object({
  name: z.string().trim().min(1, 'settings:validation.nameRequired').max(80, 'settings:validation.nameMax'),
  startingRate: optionalNumber(
    z.number({ message: 'common:validation.number' }).min(0, 'settings:validation.rateNegative').max(100_000, 'settings:validation.rateMax'),
  ),
  sortOrder: optionalNumber(
    z
      .number({ message: 'settings:validation.wholeNumber' })
      .int('settings:validation.wholeNumber')
      .min(0, 'settings:validation.sortOrderRange')
      .max(10_000, 'settings:validation.sortOrderRange'),
  ),
  isActive: z.boolean(),
})
export type ServiceCategoryInput = z.input<typeof serviceCategorySchema>
export type ServiceCategoryValues = z.output<typeof serviceCategorySchema>
