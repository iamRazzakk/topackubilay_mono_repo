/** GET /dashboard/stats (amounts in euros). */
export interface DashboardStats {
  users: { total: number; customers: number; technicians: number; companies: number; employees: number }
  totalUsers: number
  pendingVerifications: { total: number; technicians: number; companies: number }
  escrow: { total: number; stripe: number; bancontact: number; currency: string }
  jobs: { total: number; byStatus: Record<string, number> }
  revenue: { commission: number; subscriptions: number; total: number; currency: string }
  generatedAt: string
}

export type RevenuePeriod = 'weekly' | 'monthly' | 'yearly'

/** One bar of GET /dashboard/revenue?period= (euros). */
export interface RevenuePoint {
  label: string
  date: string
  commission: number
  subscriptions: number
  total: number
}
