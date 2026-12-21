/** GET /connect/status (backend/src/modules/payments/connect.service.ts). */
export interface ConnectStatus {
  hasAccount: boolean
  accountId?: string
  payoutsEnabled: boolean
  chargesEnabled: boolean
  detailsSubmitted: boolean
  requirementsDue: string[]
}

/** POST /connect/onboarding-link and /connect/dashboard-link (no body; return URLs are built by the server). */
export interface StripeLink {
  url: string
}
