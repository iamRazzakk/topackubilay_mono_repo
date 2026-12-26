import type { GrantRegion } from './types'

/** Region values; labels are translated at render with `grants:region.<value>`. */
export const GRANT_REGIONS: GrantRegion[] = ['all', 'brussels', 'flanders', 'wallonia']

/** Filter tabs: 'every' shows every grant, 'all' only nationwide ones. */
export type GrantFilter = GrantRegion | 'every'
export const GRANT_FILTERS: GrantFilter[] = ['every', ...GRANT_REGIONS]
