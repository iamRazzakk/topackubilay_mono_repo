import type { BadgeTone } from '@/core/components/ui/Badge'

import type { PayoutStatus } from './types'

/** Translation keys; translate at render with `t(...)`. */
export const PAYOUT_STATUS_LABELS: Record<PayoutStatus, string> = {
  pending: 'common:status.pending',
  paid: 'common:status.paid',
  failed: 'common:status.failed',
}

export const PAYOUT_STATUS_TONES: Record<PayoutStatus, BadgeTone> = {
  pending: 'warning',
  paid: 'success',
  failed: 'danger',
}

export type PayoutStatusFilter = PayoutStatus | 'all'

/** `label` is a translation key. */
export const PAYOUT_STATUS_FILTERS: { value: PayoutStatusFilter; label: string }[] = [
  { value: 'all', label: 'common:status.all' },
  { value: 'pending', label: 'common:status.pending' },
  { value: 'paid', label: 'common:status.paid' },
  { value: 'failed', label: 'common:status.failed' },
]
