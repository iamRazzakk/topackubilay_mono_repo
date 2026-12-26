import { z } from 'zod'

const email = z.string().trim().min(1, 'auth:validation.emailRequired').email('common:validation.email')

export const loginSchema = z.object({
  email,
  password: z.string().min(1, 'auth:validation.passwordRequired'),
})
export type LoginValues = z.infer<typeof loginSchema>

export const forgotPasswordSchema = z.object({ email })
export type ForgotPasswordValues = z.infer<typeof forgotPasswordSchema>

export const resetPasswordSchema = z
  .object({
    code: z.string().trim().regex(/^\d{6}$/, 'auth:validation.codeInvalid'),
    newPassword: z.string().min(8, 'auth:validation.passwordMin').max(128),
    confirmPassword: z.string(),
  })
  .refine((values) => values.newPassword === values.confirmPassword, {
    message: 'common:validation.passwordsMismatch',
    path: ['confirmPassword'],
  })
export type ResetPasswordValues = z.infer<typeof resetPasswordSchema>
