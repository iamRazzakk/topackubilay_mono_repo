import type { BadgeTone } from '@/core/components/ui/Badge'

import type { PayoutStatus } from './types'

export const PAYOUT_STATUS_LABELS: Record<PayoutStatus, string> = {
  pending: 'Pending',
  paid: 'Paid',
  failed: 'Failed',
}

export const PAYOUT_STATUS_TONES: Record<PayoutStatus, BadgeTone> = {
  pending: 'warning',
  paid: 'success',
  failed: 'danger',
}

export type PayoutStatusFilter = PayoutStatus | 'all'

export const PAYOUT_STATUS_FILTERS: { value: PayoutStatusFilter; label: string }[] = [
  { value: 'all', label: 'All' },
  { value: 'pending', label: 'Pending' },
  { value: 'paid', label: 'Paid' },
  { value: 'failed', label: 'Failed' },
]
