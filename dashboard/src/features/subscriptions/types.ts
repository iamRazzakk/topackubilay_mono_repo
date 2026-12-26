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

export type SubscriberStatusFilter = 'active' | 'past_due' | 'canceled' | 'incomplete'

/** GET /subscriptions/subscribers item (admin). `status` mirrors Stripe. */
export interface Subscriber {
  id: string
  status: string
  currentPeriodEnd?: string
  cancelAtPeriodEnd: boolean
  createdAt: string
  user: { id: string; name: string; email: string; role: string; avatar?: string | null; deleted: boolean } | null
  package: { id: string; name: string; audience: PackageAudience; price: number; interval: PackageInterval } | null
}

export interface SubscriberListParams {
  page?: number
  limit?: number
  search?: string
  audience?: PackageAudience
  status?: SubscriberStatusFilter
}

export interface SubscriptionRecord {
  id: string
  status: string
  currentPeriodEnd?: string
  cancelAtPeriodEnd: boolean
  createdAt: string
}

/** GET /subscriptions/subscribers/:id (admin). */
export interface SubscriberDetail extends SubscriptionRecord {
  user: {
    id: string
    name: string
    email: string
    phone?: string
    address?: string
    role: string
    avatar?: string | null
    deleted: boolean
    joinedAt: string
    company?: { id: string; name: string }
    rating?: { average: number; count: number }
    completedJobs?: number
    categories: string[]
    services: { name: string; category?: string; price: number; level: 'regular' | 'emergency' }[]
  } | null
  package: SubscriptionPackage | null
  history: SubscriptionRecord[]
}
