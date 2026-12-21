export type GrantRegion = 'all' | 'brussels' | 'flanders' | 'wallonia'

/** GET /grants item (amount in euros). */
export interface Grant {
  id: string
  amount: number
  title: string
  subtitle?: string
  learnMoreUrl?: string
  category: GrantRegion
  subsidyFor?: string
  createdAt: string
}

export interface GrantBody {
  amount: number
  title: string
  subtitle?: string
  learnMoreUrl?: string
  category: GrantRegion
  subsidyFor?: string
}

export interface GrantListParams {
  category?: GrantRegion
}
