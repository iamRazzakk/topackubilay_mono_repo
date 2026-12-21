import type { PackageAudience, PackageDurationMonths, PackageInterval } from './types'

export const AUDIENCE_LABELS: Record<PackageAudience, string> = {
  customer: 'Customers',
  technician: 'Technicians',
  company: 'Companies',
}

export const AUDIENCE_OPTIONS = (Object.keys(AUDIENCE_LABELS) as PackageAudience[]).map((value) => ({
  value,
  label: AUDIENCE_LABELS[value],
}))

export const INTERVAL_OPTIONS: { value: PackageInterval; label: string }[] = [
  { value: 'monthly', label: 'Monthly' },
  { value: 'yearly', label: 'Yearly' },
]

export const DURATION_OPTIONS: { value: `${PackageDurationMonths}`; label: string }[] = [
  { value: '1', label: 'Every month' },
  { value: '3', label: 'Every 3 months' },
  { value: '6', label: 'Every 6 months' },
  { value: '12', label: 'Every 12 months' },
]

/** "/ month", "/ 3 months", "/ year". */
export function billingPeriodLabel(interval: PackageInterval, durationMonths: number): string {
  if (interval === 'yearly') return '/ year'
  return durationMonths > 1 ? `/ ${durationMonths} months` : '/ month'
}
