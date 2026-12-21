export type CompanyStatus = 'active' | 'inactive' | 'pending'
export type CompanyVerificationStatus = 'not_submitted' | 'pending' | 'approved' | 'rejected'

export interface CompanyDocument {
  name: string
  /** Short-lived signed URL. */
  url: string
  uploadedAt?: string
}

export interface CompanyVerification {
  status: CompanyVerificationStatus
  vatNumber?: string
  registrationDocument: CompanyDocument | null
  identityDocument: CompanyDocument | null
  rejectionReason?: string
  submittedAt?: string
  reviewedAt?: string
}

/** toAdminCompany() on the backend. */
export interface Company {
  id: string
  name: string
  email: string
  phone?: string
  note?: string
  bio?: string
  logo?: string | null
  status: CompanyStatus
  adminUserId?: string
  verification: CompanyVerification
  address?: string
  location: { latitude: number; longitude: number } | null
  dispatchZoneKm?: number
  categories: string[]
  rating: { average: number; count: number }
  completedJobs: number
  payoutsEnabled: boolean
  createdAt: string
  updatedAt: string
}
