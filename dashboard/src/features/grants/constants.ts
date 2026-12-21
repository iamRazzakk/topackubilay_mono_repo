import type { GrantRegion } from './types'

export const GRANT_REGION_LABELS: Record<GrantRegion, string> = {
  all: 'All regions',
  brussels: 'Brussels',
  flanders: 'Flanders',
  wallonia: 'Wallonia',
}

export const GRANT_REGIONS = Object.keys(GRANT_REGION_LABELS) as GrantRegion[]

export const GRANT_REGION_OPTIONS = GRANT_REGIONS.map((value) => ({ value, label: GRANT_REGION_LABELS[value] }))

/** Filter tabs: 'every' shows every grant, 'all' only nationwide ones. */
export type GrantFilter = GrantRegion | 'every'
export const GRANT_FILTER_OPTIONS: { value: GrantFilter; label: string }[] = [
  { value: 'every', label: 'All' },
  ...GRANT_REGIONS.map((value) => ({ value, label: value === 'all' ? 'Nationwide' : GRANT_REGION_LABELS[value] })),
]
