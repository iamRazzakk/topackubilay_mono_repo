import { z } from 'zod';

export const passwordSchema = z.string().min(8, 'Password must be at least 8 characters').max(128);
const emailSchema = z.string().trim().toLowerCase().email('Invalid email').max(254);

export const registerBody = z.object({
  role: z.enum(['customer', 'technician']).default('customer'),
  name: z.string().trim().min(1).max(120),
  email: emailSchema,
  password: passwordSchema,
  phone: z.string().trim().max(40).optional(),
  language: z.string().trim().min(2).max(10).optional(),
  vatNumber: z.string().trim().max(40).optional(),
});
export type RegisterBody = z.infer<typeof registerBody>;

export const loginBody = z.object({
  email: emailSchema,
  password: z.string().min(1).max(128),
});
export type LoginBody = z.infer<typeof loginBody>;

/** Accepts `idToken` (preferred) or `identityToken` (Apple SDK naming). */
export const socialBody = z
  .object({
    idToken: z.string().min(10).optional(),
    identityToken: z.string().min(10).optional(),
    name: z.string().trim().max(120).optional(),
  })
  .refine((body) => Boolean(body.idToken ?? body.identityToken), { message: 'idToken is required', path: ['idToken'] });
export type SocialBody = z.infer<typeof socialBody>;

export const refreshBody = z.object({ refreshToken: z.string().min(10) });
export type RefreshBody = z.infer<typeof refreshBody>;

export const forgotPasswordBody = z.object({ email: emailSchema });
export type ForgotPasswordBody = z.infer<typeof forgotPasswordBody>;

export const resetPasswordBody = z.object({
  email: emailSchema,
  code: z.string().trim().regex(/^\d{6}$/, 'Code must be 6 digits'),
  newPassword: passwordSchema,
});
export type ResetPasswordBody = z.infer<typeof resetPasswordBody>;

export const changePasswordBody = z.object({
  currentPassword: z.string().min(1).max(128),
  newPassword: passwordSchema,
});
export type ChangePasswordBody = z.infer<typeof changePasswordBody>;
