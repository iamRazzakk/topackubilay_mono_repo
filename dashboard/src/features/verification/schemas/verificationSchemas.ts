import { z } from 'zod'

import { ACCEPTED_DOCUMENT_TYPES, MAX_DOCUMENT_BYTES } from '../constants'

const documentFile = (label: string) =>
  z
    .instanceof(File, { message: `Upload the ${label}` })
    .refine((file) => ACCEPTED_DOCUMENT_TYPES.includes(file.type), 'Use a PDF, JPG, PNG or WebP file')
    .refine((file) => file.size <= MAX_DOCUMENT_BYTES, 'The file must be 10 MB or less')

export const verificationSchema = z.object({
  vatNumber: z
    .string()
    .trim()
    .min(2, 'Enter your VAT number')
    .max(40, 'The VAT number is too long'),
  registrationDocument: documentFile('company registration document'),
  identityDocument: documentFile('identity document'),
})
export type VerificationValues = z.infer<typeof verificationSchema>
