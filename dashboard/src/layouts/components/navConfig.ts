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
  label: string
  to: string
  icon: LucideIcon
  /** Only active on the exact path (home links). */
  end?: boolean
}

export const NAV_ITEMS_BY_ROLE: Record<DashboardRole, NavItem[]> = {
  admin: [
    { label: 'Overview', to: ROUTES.OVERVIEW, icon: LayoutDashboard, end: true },
    { label: 'Technicians', to: ROUTES.TECHNICIANS, icon: Wrench },
    { label: 'Companies', to: ROUTES.COMPANIES, icon: Building2 },
    { label: 'Reviews', to: ROUTES.REVIEWS, icon: Star },
    { label: 'Subscriptions', to: ROUTES.SUBSCRIPTIONS, icon: CreditCard },
    { label: 'Grants', to: ROUTES.GRANTS, icon: Gift },
    { label: 'Cost monitoring', to: ROUTES.COSTS, icon: BadgeEuro },
    { label: 'Payouts', to: ROUTES.PAYOUTS, icon: Wallet },
    { label: 'Settings', to: ROUTES.SETTINGS, icon: Settings },
    { label: 'Privacy & policies', to: ROUTES.POLICIES, icon: FileText },
  ],
  company_admin: [
    { label: 'Overview', to: ROUTES.COMPANY_OVERVIEW, icon: LayoutDashboard, end: true },
    { label: 'Employees', to: ROUTES.COMPANY_EMPLOYEES, icon: Users },
    { label: 'Messages', to: ROUTES.COMPANY_MESSAGES, icon: MessagesSquare },
    { label: 'Verification', to: ROUTES.COMPANY_VERIFICATION, icon: ShieldCheck },
    { label: 'Policies', to: ROUTES.COMPANY_POLICIES, icon: FileText },
  ],
}
