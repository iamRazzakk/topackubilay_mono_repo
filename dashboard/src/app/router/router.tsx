import type { ComponentType } from 'react'
import { createBrowserRouter, type RouteObject } from 'react-router'

import Loader from '@/core/components/Loader'
import RouteErrorPage from '@/features/errors/pages/RouteErrorPage'
import AuthLayout from '@/layouts/AuthLayout'
import DashboardLayout from '@/layouts/DashboardLayout'

import GuestRoute from './GuestRoute'
import ProtectedRoute from './ProtectedRoute'
import RoleRoute from './RoleRoute'
import RootLayout from './RootLayout'
import type { RouteHandle } from './routeHandle'
import { ROUTES } from './routes'

/** A lazy-loaded page route with a tab title (a translation key, e.g. `nav:titles.overview`). */
function page(path: string, title: string, load: () => Promise<{ default: ComponentType }>): RouteObject {
  const handle: RouteHandle = { title }
  return {
    path,
    handle,
    lazy: async () => ({ Component: (await load()).default }),
  }
}

export const router = createBrowserRouter([
  {
    element: <RootLayout />,
    errorElement: <RouteErrorPage />,
    HydrateFallback: Loader,
    children: [
      {
        element: <GuestRoute />,
        children: [
          {
            element: <AuthLayout />,
            children: [
              page(ROUTES.LOGIN, 'nav:titles.signIn', () => import('@/features/auth/pages/LoginPage')),
              page(ROUTES.FORGOT_PASSWORD, 'nav:titles.forgotPassword', () => import('@/features/auth/pages/ForgotPasswordPage')),
            ],
          },
        ],
      },
      {
        element: <ProtectedRoute />,
        children: [
          {
            element: <DashboardLayout />,
            children: [
              {
                element: <RoleRoute allow={['admin']} />,
                children: [
                  page(ROUTES.OVERVIEW, 'nav:titles.overview', () => import('@/features/overview/pages/OverviewPage')),
                  page(ROUTES.TECHNICIANS, 'nav:titles.technicians', () => import('@/features/technicians/pages/TechniciansPage')),
                  page(ROUTES.COMPANIES, 'nav:titles.companies', () => import('@/features/companies/pages/CompaniesPage')),
                  page(ROUTES.REVIEWS, 'nav:titles.reviews', () => import('@/features/reviews/pages/ReviewsPage')),
                  page(ROUTES.SUBSCRIPTIONS, 'nav:titles.subscriptions', () => import('@/features/subscriptions/pages/SubscriptionsPage')),
                  page(ROUTES.SUBSCRIBER_DETAIL, 'nav:titles.subscriber', () => import('@/features/subscriptions/pages/SubscriberDetailPage')),
                  page(ROUTES.GRANTS, 'nav:titles.grants', () => import('@/features/grants/pages/GrantsPage')),
                  page(ROUTES.SETTINGS, 'nav:titles.settings', () => import('@/features/settings/pages/SettingsPage')),
                  page(ROUTES.COSTS, 'nav:titles.costs', () => import('@/features/costs/pages/CostMonitoringPage')),
                  page(ROUTES.PAYOUTS, 'nav:titles.payouts', () => import('@/features/payouts/pages/PayoutsPage')),
                  page(ROUTES.POLICIES, 'nav:titles.policies', () => import('@/features/settings/pages/PoliciesPage')),
                  page(ROUTES.USERS, 'nav:titles.users', () => import('@/features/users/pages/UsersListPage')),
                  page(ROUTES.USER_DETAIL, 'nav:titles.user', () => import('@/features/users/pages/UserDetailPage')),
                  page(ROUTES.PROFILE, 'nav:titles.profile', () => import('@/features/profile/pages/ProfilePage')),
                ],
              },
              {
                element: <RoleRoute allow={['company_admin']} />,
                children: [
                  page(ROUTES.COMPANY_OVERVIEW, 'nav:titles.overview', () => import('@/features/company-work/pages/CompanyOverviewPage')),
                  page(ROUTES.COMPANY_EMPLOYEES, 'nav:titles.employees', () => import('@/features/employees/pages/EmployeesPage')),
                  page(ROUTES.COMPANY_MESSAGES, 'nav:titles.messages', () => import('@/features/conversations/pages/MessagesPage')),
                  page(ROUTES.COMPANY_VERIFICATION, 'nav:titles.verification', () => import('@/features/verification/pages/VerificationPage')),
                  page(ROUTES.COMPANY_POLICIES, 'nav:titles.companyPolicies', () => import('@/features/settings/pages/PolicyViewPage')),
                  page(ROUTES.COMPANY_PAYMENTS, 'nav:titles.payments', () => import('@/features/payments/pages/PaymentsReturnPage')),
                ],
              },
            ],
          },
        ],
      },
      page('*', 'Page not found', () => import('@/features/errors/pages/NotFoundPage')),
    ],
  },
])
