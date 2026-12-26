import type { PackageAudience, PackageDurationMonths, PackageInterval } from './types'

/** Option values only: labels are translated at render (`subscriptions:audience.*`, `interval.*`, `duration.every`). */
export const AUDIENCES: PackageAudience[] = ['customer', 'technician', 'company']

export const INTERVALS: PackageInterval[] = ['monthly', 'yearly']

export const DURATIONS: PackageDurationMonths[] = [1, 3, 6, 12]
