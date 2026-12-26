import { useTranslation } from 'react-i18next'

import Badge from '@/core/components/ui/Badge'

import { PAYOUT_STATUS_LABELS, PAYOUT_STATUS_TONES } from '../constants'
import type { PayoutStatus } from '../types'

export default function PayoutStatusBadge({ status }: { status: PayoutStatus }) {
  const { t } = useTranslation('payouts')
  return (
    <Badge tone={PAYOUT_STATUS_TONES[status]} variant="outline">
      {t(PAYOUT_STATUS_LABELS[status])}
    </Badge>
  )
}
