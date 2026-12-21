import { z } from 'zod'

const optionalText = (max: number, label: string) =>
  z.string().trim().max(max, `${label} must be ${max} characters or less`)

export const employeeSchema = z.object({
  name: z.string().trim().min(1, 'Enter the employee’s name').max(120),
  email: z.string().trim().min(1, 'Enter an email address').email('Enter a valid email address').max(254),
  phone: optionalText(40, 'Phone'),
  skill: optionalText(80, 'Skill'),
  note: optionalText(120, 'Note'),
})
export type EmployeeValues = z.infer<typeof employeeSchema>
