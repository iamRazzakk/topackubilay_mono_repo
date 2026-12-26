import { z } from 'zod'

/** Mirrors createCompanyBody (backend): name 1–120, email, phone ≤ 40, note ≤ 120. */
export const companyFormSchema = z.object({
  name: z.string().trim().min(1, 'companies:validation.nameRequired').max(120, 'companies:validation.max120'),
  email: z.string().trim().min(1, 'companies:validation.emailRequired').email('common:validation.email'),
  phone: z.string().trim().max(40, 'companies:validation.max40'),
  note: z.string().trim().max(120, 'companies:validation.max120'),
})
export type CompanyFormValues = z.infer<typeof companyFormSchema>

export interface CompanyBody {
  name: string
  email: string
  phone?: string
  note?: string
}
