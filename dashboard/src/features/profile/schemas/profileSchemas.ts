import { z } from 'zod'

export const profileSchema = z.object({
  name: z.string().trim().min(1, 'profile:validation.nameRequired').max(120),
  phone: z.string().trim().max(40, 'profile:validation.phoneMax'),
})
export type ProfileValues = z.infer<typeof profileSchema>

export const passwordSchema = z
  .object({
    currentPassword: z.string().min(1, 'profile:validation.currentPasswordRequired'),
    newPassword: z.string().min(8, 'profile:validation.passwordMin').max(128),
    confirmPassword: z.string(),
  })
  .refine((values) => values.newPassword === values.confirmPassword, {
    message: 'common:validation.passwordsMismatch',
    path: ['confirmPassword'],
  })
  .refine((values) => values.newPassword !== values.currentPassword, {
    message: 'profile:validation.passwordSame',
    path: ['newPassword'],
  })
export type PasswordValues = z.infer<typeof passwordSchema>
