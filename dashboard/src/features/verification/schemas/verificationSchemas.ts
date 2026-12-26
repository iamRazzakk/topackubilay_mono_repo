import { z } from 'zod'

import { ACCEPTED_DOCUMENT_TYPES, MAX_DOCUMENT_BYTES } from '../constants'

/** Messages are translation keys (see translateMessage). */
const documentFile = (requiredMessage: string) =>
  z
    .instanceof(File, { message: requiredMessage })
    .refine((file) => ACCEPTED_DOCUMENT_TYPES.includes(file.type), 'verification:validation.fileType')
    .refine((file) => file.size <= MAX_DOCUMENT_BYTES, 'verification:validation.fileSize')

export const verificationSchema = z.object({
  vatNumber: z
    .string()
    .trim()
    .min(2, 'verification:validation.vatRequired')
    .max(40, 'verification:validation.vatTooLong'),
  registrationDocument: documentFile('verification:validation.registrationRequired'),
  identityDocument: documentFile('verification:validation.identityRequired'),
})
export type VerificationValues = z.infer<typeof verificationSchema>
