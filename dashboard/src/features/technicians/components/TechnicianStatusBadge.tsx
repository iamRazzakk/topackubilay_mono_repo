import { useTranslation } from 'react-i18next'

import Badge, { type BadgeTone } from '@/core/components/ui/Badge'
import type { UserStatus } from '@/types/user'

const TONES: Record<UserStatus, BadgeTone> = {
  active: 'success',
  blocked: 'danger',
  pending: 'warning',
  rejected: 'neutral',
}

const LABEL_KEYS: Record<UserStatus, string> = {
  active: 'common:status.verified',
  blocked: 'common:status.blocked',
  pending: 'common:status.pending',
  rejected: 'common:status.rejected',
}

export default function TechnicianStatusBadge({ status }: { status: UserStatus }) {
  const { t } = useTranslation()
  return (
    <Badge tone={TONES[status] ?? 'neutral'} variant="outline">
      {LABEL_KEYS[status] ? t(LABEL_KEYS[status]) : status}
    </Badge>
  )
}
