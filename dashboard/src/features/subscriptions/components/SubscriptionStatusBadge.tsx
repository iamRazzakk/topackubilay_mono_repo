import { useTranslation } from 'react-i18next'

import Badge, { type BadgeTone } from '@/core/components/ui/Badge'

import { subscriptionStatusGroup, type SubscriptionStatusGroup } from '../utils/subscriptionStatus'

const TONES: Record<SubscriptionStatusGroup, BadgeTone> = {
  active: 'success',
  past_due: 'warning',
  canceled: 'neutral',
  incomplete: 'primary',
}

export default function SubscriptionStatusBadge({ status }: { status: string }) {
  const { t } = useTranslation('subscriptions')
  const group = subscriptionStatusGroup(status)
  return (
    <Badge tone={TONES[group]} variant="outline">
      {t(`subscribers.status.${group}`)}
    </Badge>
  )
}
