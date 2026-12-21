import type { BadgeTone } from '@/core/components/ui/Badge'

import type { VerificationStatus } from './types'

export const ACCEPTED_DOCUMENT_TYPES = ['application/pdf', 'image/jpeg', 'image/png', 'image/webp']
export const ACCEPT_ATTRIBUTE = '.pdf,.jpg,.jpeg,.png,.webp'
export const MAX_DOCUMENT_BYTES = 10 * 1024 * 1024

export const VERIFICATION_STATUS: Record<VerificationStatus, { label: string; tone: BadgeTone }> = {
  not_submitted: { label: 'Not submitted', tone: 'neutral' },
  pending: { label: 'Under review', tone: 'warning' },
  approved: { label: 'Verified', tone: 'success' },
  rejected: { label: 'Rejected', tone: 'danger' },
}
