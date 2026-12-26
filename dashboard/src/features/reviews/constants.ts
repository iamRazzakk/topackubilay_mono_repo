import type { BadgeTone } from '@/core/components/ui/Badge'

import type { AppealCategory, AppealStatus, ReviewPartyRole } from './types'

// The *_LABELS maps and option lists hold translation keys; translate them at render with `t(...)`.

export const APPEAL_CATEGORY_LABELS: Record<AppealCategory, string> = {
  false_review: 'reviews:category.false_review',
  abuse: 'reviews:category.abuse',
  offensive: 'reviews:category.offensive',
  off_topic: 'reviews:category.off_topic',
  misleading: 'reviews:category.misleading',
  policy_violation: 'reviews:category.policy_violation',
  spam: 'reviews:category.spam',
  mistake: 'reviews:category.mistake',
  other: 'reviews:category.other',
}

export const APPEAL_STATUS_LABELS: Record<AppealStatus, string> = {
  open: 'reviews:status.open',
  review_removed: 'reviews:status.review_removed',
  dismissed: 'reviews:status.dismissed',
}

export const APPEAL_STATUS_TONES: Record<AppealStatus, BadgeTone> = {
  open: 'warning',
  review_removed: 'success',
  dismissed: 'neutral',
}

export const PARTY_ROLE_LABELS: Record<ReviewPartyRole, string> = {
  customer: 'common:roles.customer',
  technician: 'common:roles.technician',
  company: 'common:labels.company',
}

export type AppealFilter = 'all' | AppealStatus

export const APPEAL_FILTER_OPTIONS: Array<{ value: AppealFilter; label: string }> = [
  { value: 'open', label: 'reviews:status.open' },
  { value: 'review_removed', label: 'reviews:status.review_removed' },
  { value: 'dismissed', label: 'reviews:status.dismissed' },
  { value: 'all', label: 'common:status.all' },
]
