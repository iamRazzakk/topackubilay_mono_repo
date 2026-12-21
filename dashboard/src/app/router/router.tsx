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

/** A lazy-loaded page route with a tab title. */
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
              page(ROUTES.LOGIN, 'Sign in', () => import('@/features/auth/pages/LoginPage')),
              page(ROUTES.FORGOT_PASSWORD, 'Forgot password', () => import('@/features/auth/pages/ForgotPasswordPage')),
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
                  page(ROUTES.OVERVIEW, 'Overview', () => import('@/features/overview/pages/OverviewPage')),
                  page(ROUTES.TECHNICIANS, 'Technicians', () => import('@/features/technicians/pages/TechniciansPage')),
                  page(ROUTES.COMPANIES, 'Companies', () => import('@/features/companies/pages/CompaniesPage')),
                  page(ROUTES.REVIEWS, 'Reviews', () => import('@/features/reviews/pages/ReviewsPage')),
                  page(ROUTES.SUBSCRIPTIONS, 'Subscriptions', () => import('@/features/subscriptions/pages/SubscriptionsPage')),
                  page(ROUTES.GRANTS, 'Grants', () => import('@/features/grants/pages/GrantsPage')),
                  page(ROUTES.SETTINGS, 'Settings', () => import('@/features/settings/pages/SettingsPage')),
                  page(ROUTES.COSTS, 'Cost monitoring', () => import('@/features/costs/pages/CostMonitoringPage')),
                  page(ROUTES.PAYOUTS, 'Payouts', () => import('@/features/payouts/pages/PayoutsPage')),
                  page(ROUTES.POLICIES, 'Privacy & policies', () => import('@/features/settings/pages/PoliciesPage')),
                  page(ROUTES.USERS, 'Users', () => import('@/features/users/pages/UsersListPage')),
                  page(ROUTES.USER_DETAIL, 'User', () => import('@/features/users/pages/UserDetailPage')),
                  page(ROUTES.PROFILE, 'Profile', () => import('@/features/profile/pages/ProfilePage')),
                ],
              },
              {
                element: <RoleRoute allow={['company_admin']} />,
                children: [
                  page(ROUTES.COMPANY_OVERVIEW, 'Overview', () => import('@/features/company-work/pages/CompanyOverviewPage')),
                  page(ROUTES.COMPANY_EMPLOYEES, 'Employees', () => import('@/features/employees/pages/EmployeesPage')),
                  page(ROUTES.COMPANY_MESSAGES, 'Messages', () => import('@/features/conversations/pages/MessagesPage')),
                  page(ROUTES.COMPANY_VERIFICATION, 'Verification', () => import('@/features/verification/pages/VerificationPage')),
                  page(ROUTES.COMPANY_POLICIES, 'Policies', () => import('@/features/settings/pages/PolicyViewPage')),
                  page(ROUTES.COMPANY_PAYMENTS, 'Payments', () => import('@/features/payments/pages/PaymentsReturnPage')),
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
