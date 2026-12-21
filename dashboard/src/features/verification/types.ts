export type VerificationStatus = 'not_submitted' | 'pending' | 'approved' | 'rejected'

export interface VerificationDocument {
  name: string
  /** Signed link, valid for 5 minutes. */
  url: string | null
  uploadedAt?: string
}

/** GET/POST /company/verification (toVerification in backend/src/modules/companies/company.presenter.ts). */
export interface CompanyVerification {
  status: VerificationStatus
  vatNumber?: string
  registrationDocument: VerificationDocument | null
  identityDocument: VerificationDocument | null
  rejectionReason?: string
  submittedAt?: string
  reviewedAt?: string
}
