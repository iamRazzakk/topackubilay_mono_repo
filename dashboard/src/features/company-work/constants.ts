import type { BadgeTone } from '@/core/components/ui/Badge'

import type { WorkKind, WorkUrgency } from './types'

export const WORK_PAGE_SIZE = 8

export const WORK_KIND_LABELS: Record<WorkKind, string> = {
  annual_recurring: 'Annual service',
  dispatch: 'One-off request',
}

export const WORK_URGENCY: Record<WorkUrgency, { label: string; tone: BadgeTone }> = {
  low: { label: 'Low urgency', tone: 'neutral' },
  medium: { label: 'Medium urgency', tone: 'warning' },
  high: { label: 'Urgent', tone: 'danger' },
}

export const WORK_KIND_FILTERS: Array<{ value: WorkKind | 'all'; label: string }> = [
  { value: 'all', label: 'All' },
  { value: 'dispatch', label: 'One-off' },
  { value: 'annual_recurring', label: 'Annual' },
]

/** Prefix of queryKeys.company.work(params). */
export const COMPANY_WORK_KEY = ['company', 'work'] as const
