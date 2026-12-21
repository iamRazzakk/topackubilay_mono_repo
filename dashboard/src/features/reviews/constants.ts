import type { BadgeTone } from '@/core/components/ui/Badge'

import type { AppealCategory, AppealStatus, ReviewPartyRole } from './types'

export const APPEAL_CATEGORY_LABELS: Record<AppealCategory, string> = {
  false_review: 'False review',
  abuse: 'Abuse',
  offensive: 'Offensive',
  off_topic: 'Off topic',
  misleading: 'Misleading',
  policy_violation: 'Policy violation',
  spam: 'Spam',
  mistake: 'Mistake',
  other: 'Other',
}

export const APPEAL_STATUS_LABELS: Record<AppealStatus, string> = {
  open: 'Open',
  review_removed: 'Review removed',
  dismissed: 'Dismissed',
}

export const APPEAL_STATUS_TONES: Record<AppealStatus, BadgeTone> = {
  open: 'warning',
  review_removed: 'success',
  dismissed: 'neutral',
}

export const PARTY_ROLE_LABELS: Record<ReviewPartyRole, string> = {
  customer: 'Customer',
  technician: 'Technician',
  company: 'Company',
}

export type AppealFilter = 'all' | AppealStatus

export const APPEAL_FILTER_OPTIONS: Array<{ value: AppealFilter; label: string }> = [
  { value: 'open', label: 'Open' },
  { value: 'review_removed', label: 'Review removed' },
  { value: 'dismissed', label: 'Dismissed' },
  { value: 'all', label: 'All' },
]
