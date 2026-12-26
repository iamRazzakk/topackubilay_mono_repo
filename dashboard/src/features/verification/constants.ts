import type { BadgeTone } from '@/core/components/ui/Badge'

import type { VerificationStatus } from './types'

export const ACCEPTED_DOCUMENT_TYPES = ['application/pdf', 'image/jpeg', 'image/png', 'image/webp']
export const ACCEPT_ATTRIBUTE = '.pdf,.jpg,.jpeg,.png,.webp'
export const MAX_DOCUMENT_BYTES = 10 * 1024 * 1024

/** `labelKey` is a translation key; translate it at render with `t(labelKey)`. */
export const VERIFICATION_STATUS: Record<VerificationStatus, { labelKey: string; tone: BadgeTone }> = {
  not_submitted: { labelKey: 'verification:status.notSubmitted', tone: 'neutral' },
  pending: { labelKey: 'verification:status.underReview', tone: 'warning' },
  approved: { labelKey: 'common:status.verified', tone: 'success' },
  rejected: { labelKey: 'common:status.rejected', tone: 'danger' },
}
