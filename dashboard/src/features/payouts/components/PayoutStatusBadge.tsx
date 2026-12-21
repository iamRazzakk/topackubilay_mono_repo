import Badge from '@/core/components/ui/Badge'

import { PAYOUT_STATUS_LABELS, PAYOUT_STATUS_TONES } from '../constants'
import type { PayoutStatus } from '../types'

export default function PayoutStatusBadge({ status }: { status: PayoutStatus }) {
  return (
    <Badge tone={PAYOUT_STATUS_TONES[status]} variant="outline">
      {PAYOUT_STATUS_LABELS[status]}
    </Badge>
  )
}
