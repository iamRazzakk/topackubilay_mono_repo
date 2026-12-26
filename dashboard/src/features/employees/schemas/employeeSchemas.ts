import { z } from 'zod'

/** `message` is a translation key, resolved by Field. */
const optionalText = (max: number, message: string) => z.string().trim().max(max, message)

export const employeeSchema = z.object({
  name: z.string().trim().min(1, 'employees:validation.nameRequired').max(120, 'employees:validation.nameMax'),
  email: z.string().trim().min(1, 'employees:validation.emailRequired').email('common:validation.email').max(254, 'employees:validation.emailMax'),
  phone: optionalText(40, 'employees:validation.phoneMax'),
  skill: optionalText(80, 'employees:validation.skillMax'),
  note: optionalText(120, 'employees:validation.noteMax'),
})
export type EmployeeValues = z.infer<typeof employeeSchema>
