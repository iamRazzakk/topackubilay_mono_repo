import {
  BadgeEuro,
  Building2,
  CreditCard,
  FileText,
  Gift,
  LayoutDashboard,
  MessagesSquare,
  Settings,
  ShieldCheck,
  Star,
  Users,
  Wallet,
  Wrench,
  type LucideIcon,
} from 'lucide-react'

import { ROUTES } from '@/app/router/routes'
import type { DashboardRole } from '@/types/user'

export interface NavItem {
  /** Translation key in the `nav` namespace, e.g. `items.overview`. */
  labelKey: string
  to: string
  icon: LucideIcon
  /** Only active on the exact path (home links). */
  end?: boolean
}

export const NAV_ITEMS_BY_ROLE: Record<DashboardRole, NavItem[]> = {
  admin: [
    { labelKey: 'items.overview', to: ROUTES.OVERVIEW, icon: LayoutDashboard, end: true },
    { labelKey: 'items.technicians', to: ROUTES.TECHNICIANS, icon: Wrench },
    { labelKey: 'items.companies', to: ROUTES.COMPANIES, icon: Building2 },
    { labelKey: 'items.reviews', to: ROUTES.REVIEWS, icon: Star },
    { labelKey: 'items.subscriptions', to: ROUTES.SUBSCRIPTIONS, icon: CreditCard },
    { labelKey: 'items.grants', to: ROUTES.GRANTS, icon: Gift },
    { labelKey: 'items.costs', to: ROUTES.COSTS, icon: BadgeEuro },
    { labelKey: 'items.payouts', to: ROUTES.PAYOUTS, icon: Wallet },
    { labelKey: 'items.settings', to: ROUTES.SETTINGS, icon: Settings },
    { labelKey: 'items.policies', to: ROUTES.POLICIES, icon: FileText },
  ],
  company_admin: [
    { labelKey: 'items.overview', to: ROUTES.COMPANY_OVERVIEW, icon: LayoutDashboard, end: true },
    { labelKey: 'items.employees', to: ROUTES.COMPANY_EMPLOYEES, icon: Users },
    { labelKey: 'items.messages', to: ROUTES.COMPANY_MESSAGES, icon: MessagesSquare },
    { labelKey: 'items.verification', to: ROUTES.COMPANY_VERIFICATION, icon: ShieldCheck },
    { labelKey: 'items.companyPolicies', to: ROUTES.COMPANY_POLICIES, icon: FileText },
  ],
}
