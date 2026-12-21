import { z } from 'zod'

export const profileSchema = z.object({
  name: z.string().trim().min(1, 'Enter your name').max(120),
  phone: z.string().trim().max(40, 'Phone must be 40 characters or less'),
})
export type ProfileValues = z.infer<typeof profileSchema>

export const passwordSchema = z
  .object({
    currentPassword: z.string().min(1, 'Enter your current password'),
    newPassword: z.string().min(8, 'Use at least 8 characters').max(128),
    confirmPassword: z.string(),
  })
  .refine((values) => values.newPassword === values.confirmPassword, {
    message: 'The passwords do not match',
    path: ['confirmPassword'],
  })
  .refine((values) => values.newPassword !== values.currentPassword, {
    message: 'Choose a password different from the current one',
    path: ['newPassword'],
  })
export type PasswordValues = z.infer<typeof passwordSchema>
