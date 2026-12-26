import type { BadgeTone } from '@/core/components/ui/Badge'

import type { WorkKind, WorkUrgency } from './types'

export const WORK_PAGE_SIZE = 8

/** Label keys below are `company-work` keys, translated at render. */
export const WORK_KIND_LABEL_KEYS: Record<WorkKind, string> = {
  annual_recurring: 'kind.annual_recurring',
  dispatch: 'kind.dispatch',
}

export const WORK_URGENCY: Record<WorkUrgency, { labelKey: string; tone: BadgeTone }> = {
  low: { labelKey: 'urgency.low', tone: 'neutral' },
  medium: { labelKey: 'urgency.medium', tone: 'warning' },
  high: { labelKey: 'urgency.high', tone: 'danger' },
}

export const WORK_KIND_FILTERS: Array<{ value: WorkKind | 'all'; labelKey: string }> = [
  { value: 'all', labelKey: 'work.filters.all' },
  { value: 'dispatch', labelKey: 'work.filters.dispatch' },
  { value: 'annual_recurring', labelKey: 'work.filters.annual_recurring' },
]

/** Prefix of queryKeys.company.work(params). */
export const COMPANY_WORK_KEY = ['company', 'work'] as const
