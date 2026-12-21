/** GET /company/stats (backend/src/modules/jobs/companyStats.service.ts). Money in euros. */
export interface CompanyStats {
  employees: number
  activeEmployees: number
  projectsInQueue: number
  activeJobs: number
  completedThisMonth: number
  completedJobs: number
  totalJobs: number
  jobsByStatus: Record<string, number>
  earnings: { total: number; paid: number; pending: number; inEscrow: number; currency: string }
  rating: { average: number; count: number }
}

export type WorkKind = 'annual_recurring' | 'dispatch'
export type WorkUrgency = 'low' | 'medium' | 'high'

/** GET /company/work item (backend/src/modules/assets/opportunities.service.ts). */
export interface WorkRequest {
  id: string
  kind: WorkKind
  urgency: WorkUrgency
  title: string
  name: string
  category: string | null
  categoryId?: string
  description?: string
  address?: string
  targetInspectionDate?: string
  distanceKm: number | null
  customer: { id: string; name: string; isOnline: boolean }
  /** This company's thread about the request, if one was opened already. */
  conversationId: string | null
  images: string[]
  createdAt: string
}

export interface WorkListParams {
  page?: number
  limit?: number
  search?: string
  kind?: WorkKind | 'all'
}
