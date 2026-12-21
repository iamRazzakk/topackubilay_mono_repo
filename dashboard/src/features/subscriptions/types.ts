export type PackageAudience = 'customer' | 'technician' | 'company'
export type PackageInterval = 'monthly' | 'yearly'
export type PackageDurationMonths = 1 | 3 | 6 | 12

/** GET /subscriptions/packages item (price in euros). */
export interface SubscriptionPackage {
  id: string
  packageId: string
  name: string
  price: number
  currency: string
  audience: PackageAudience
  interval: PackageInterval
  durationMonths: PackageDurationMonths
  features: string[]
  isActive: boolean
  activeUsers: number
  activeUserAvatars: string[]
}

export interface PackageBody {
  name: string
  price: number
  audience: PackageAudience
  interval: PackageInterval
  durationMonths: PackageDurationMonths
  features: string[]
  isActive: boolean
}

export interface SubscriptionSettings {
  enabled: boolean
}
