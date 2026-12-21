import { z } from 'zod'

/** Mirrors createCompanyBody (backend): name 1–120, email, phone ≤ 40, note ≤ 120. */
export const companyFormSchema = z.object({
  name: z.string().trim().min(1, 'Enter the company name').max(120, 'Use at most 120 characters'),
  email: z.string().trim().min(1, 'Enter the email address').email('Enter a valid email address'),
  phone: z.string().trim().max(40, 'Use at most 40 characters'),
  note: z.string().trim().max(120, 'Use at most 120 characters'),
})
export type CompanyFormValues = z.infer<typeof companyFormSchema>

export interface CompanyBody {
  name: string
  email: string
  phone?: string
  note?: string
}
