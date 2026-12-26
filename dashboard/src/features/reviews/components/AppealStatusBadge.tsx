import { useTranslation } from 'react-i18next'

import Badge from '@/core/components/ui/Badge'

import { APPEAL_STATUS_LABELS, APPEAL_STATUS_TONES } from '../constants'
import type { AppealStatus } from '../types'

export default function AppealStatusBadge({ status }: { status: AppealStatus }) {
  const { t } = useTranslation('reviews')
  const labelKey = APPEAL_STATUS_LABELS[status]
  return (
    <Badge tone={APPEAL_STATUS_TONES[status] ?? 'neutral'} variant="outline">
      {labelKey ? t(labelKey) : status}
    </Badge>
  )
}
