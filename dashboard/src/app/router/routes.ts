import type { UserRole } from '@/types/user'

export const ROUTES = {
  LOGIN: '/login',
  FORGOT_PASSWORD: '/forgot-password',

  OVERVIEW: '/',
  TECHNICIANS: '/technicians',
  COMPANIES: '/companies',
  REVIEWS: '/reviews',
  SUBSCRIPTIONS: '/subscriptions',
  SUBSCRIBER_DETAIL: '/subscriptions/subscribers/:id',
  GRANTS: '/grants',
  SETTINGS: '/settings',
  COSTS: '/costs',
  PAYOUTS: '/payouts',
  POLICIES: '/policies',
  USERS: '/users',
  USER_DETAIL: '/users/:id',
  PROFILE: '/profile',

  COMPANY_OVERVIEW: '/company',
  COMPANY_EMPLOYEES: '/company/employees',
  COMPANY_MESSAGES: '/company/messages',
  COMPANY_VERIFICATION: '/company/verification',
  COMPANY_POLICIES: '/company/policies',
  COMPANY_PAYMENTS: '/company/payments',
} as const

export const subscriberDetailPath = (id: string) => `/subscriptions/subscribers/${id}`
export const userDetailPath = (id: string) => `/users/${id}`
export const companyMessagesPath = (conversationId?: string) =>
  conversationId ? `${ROUTES.COMPANY_MESSAGES}?conversation=${encodeURIComponent(conversationId)}` : ROUTES.COMPANY_MESSAGES

/** Each dashboard role's home page. */
export function homePathFor(role: UserRole | undefined | null): string {
  return role === 'company_admin' ? ROUTES.COMPANY_OVERVIEW : ROUTES.OVERVIEW
}
