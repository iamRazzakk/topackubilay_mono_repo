import i18n from '@/core/i18n'
import { formatDate } from '@/core/utils/format'

import { WORK_KIND_LABEL_KEYS, WORK_URGENCY } from './constants'
import type { WorkRequest } from './types'

export interface WorkCardData {
  id: string
  title: string
  category: string
  kindLabel: string
  urgencyLabel: string
  urgencyTone: (typeof WORK_URGENCY)[keyof typeof WORK_URGENCY]['tone']
  customerName: string
  description?: string
  address?: string
  distanceLabel?: string
  targetDateLabel?: string
  postedLabel: string
  imageUrl?: string
  imageCount: number
  conversationId: string | null
}

/** WorkRequest (API) → what WorkCard displays. Call at render: labels follow the current language. */
export function toWorkCardProps(work: WorkRequest): WorkCardData {
  const t = i18n.getFixedT(null, 'company-work')
  const kindKey = WORK_KIND_LABEL_KEYS[work.kind]
  const urgency = WORK_URGENCY[work.urgency] ?? WORK_URGENCY.medium
  return {
    id: work.id,
    title: work.title || work.name,
    category: work.category ?? t('card.generalCategory'),
    kindLabel: kindKey ? t(kindKey) : work.kind,
    urgencyLabel: t(urgency.labelKey),
    urgencyTone: urgency.tone,
    customerName: work.customer.name,
    description: work.description,
    address: work.address,
    distanceLabel: work.distanceKm === null ? undefined : t('card.distance', { distance: work.distanceKm }),
    targetDateLabel: work.targetInspectionDate ? formatDate(work.targetInspectionDate) : undefined,
    postedLabel: t('card.posted', { date: formatDate(work.createdAt) }),
    imageUrl: work.images[0],
    imageCount: work.images.length,
    conversationId: work.conversationId,
  }
}
