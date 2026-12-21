export type AppealStatus = 'open' | 'review_removed' | 'dismissed'
export type AppealCategory =
  | 'false_review'
  | 'abuse'
  | 'offensive'
  | 'off_topic'
  | 'misleading'
  | 'policy_violation'
  | 'spam'
  | 'mistake'
  | 'other'
export type ReviewPartyRole = 'customer' | 'technician' | 'company'
export type AppealDecision = 'remove_review' | 'dismiss'

export interface ReviewAuthor {
  id: string
  name: string
  avatar?: string
}

/** toAdminAppeal() on the backend: GET /reviews/appeals row. */
export interface ReviewAppeal {
  id: string
  code: string
  category: AppealCategory
  description: string
  status: AppealStatus
  appellant: { id: string; name: string; role: ReviewPartyRole }
  review: {
    id: string
    code: string
    rating: number
    text?: string
    status: 'visible' | 'removed'
    author: ReviewAuthor
    createdAt: string
  } | null
  createdAt: string
  decidedAt?: string
}
