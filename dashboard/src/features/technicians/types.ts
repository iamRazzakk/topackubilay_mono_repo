import type { UserStatus } from '@/types/user'

export interface CategoryReference {
  id: string
  name: string
}

export interface TechnicianService {
  id: string
  name: string
  categoryId?: string
  price: number
  level: 'regular' | 'emergency'
}

/**
 * GET /technicians and /technicians/applications row (presentForAdmin): the public user
 * plus profile fields. `id` is the user id. Without a profile only the user fields and `profile: null` come back.
 */
export interface Technician {
  id: string
  name: string
  email: string
  phone?: string
  avatar?: string | null
  address?: string
  status: UserStatus
  createdAt: string
  rating: { average: number; count: number }
  profile?: null
  vatNumber?: string
  cbeDocument?: { key: string; name: string; uploadedAt?: string; url?: string } | null
  verificationStatus?: UserStatus
  rejectionReason?: string
  categories?: CategoryReference[]
  services?: TechnicianService[]
  completedJobs?: number
  payoutsEnabled?: boolean
  reviewedAt?: string
  submittedAt?: string
}

export type TechnicianTab = 'technicians' | 'applications'
