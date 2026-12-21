import Badge from '@/core/components/ui/Badge'

import { APPEAL_STATUS_LABELS, APPEAL_STATUS_TONES } from '../constants'
import type { AppealStatus } from '../types'

export default function AppealStatusBadge({ status }: { status: AppealStatus }) {
  return (
    <Badge tone={APPEAL_STATUS_TONES[status] ?? 'neutral'} variant="outline">
      {APPEAL_STATUS_LABELS[status] ?? status}
    </Badge>
  )
}
