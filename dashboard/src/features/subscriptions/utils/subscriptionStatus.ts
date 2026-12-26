export type SubscriptionStatusGroup = 'active' | 'past_due' | 'canceled' | 'incomplete'

/** Groups Stripe's statuses into the four the dashboard shows. */
export function subscriptionStatusGroup(status: string): SubscriptionStatusGroup {
  if (status === 'active' || status === 'trialing') return 'active'
  if (status === 'past_due' || status === 'unpaid') return 'past_due'
  if (status === 'canceled' || status === 'incomplete_expired') return 'canceled'
  return 'incomplete'
}
