import { formatDate } from '@/core/utils/format'

import { WORK_KIND_LABELS, WORK_URGENCY } from './constants'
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

/** WorkRequest (API) → what WorkCard displays. */
export function toWorkCardProps(work: WorkRequest): WorkCardData {
  const urgency = WORK_URGENCY[work.urgency] ?? WORK_URGENCY.medium
  return {
    id: work.id,
    title: work.title || work.name,
    category: work.category ?? 'General',
    kindLabel: WORK_KIND_LABELS[work.kind] ?? work.kind,
    urgencyLabel: urgency.label,
    urgencyTone: urgency.tone,
    customerName: work.customer.name,
    description: work.description,
    address: work.address,
    distanceLabel: work.distanceKm === null ? undefined : `${work.distanceKm} km away`,
    targetDateLabel: work.targetInspectionDate ? formatDate(work.targetInspectionDate) : undefined,
    postedLabel: `Posted ${formatDate(work.createdAt)}`,
    imageUrl: work.images[0],
    imageCount: work.images.length,
    conversationId: work.conversationId,
  }
}
