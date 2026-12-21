import type { ListParams } from '@/core/api/types'

export type PayoutStatus = 'pending' | 'paid' | 'failed'
export type PayoutRecipientType = 'technician' | 'company'

/** GET /payouts item (amount in euros). */
export interface Payout {
  id: string
  recipientName: string
  recipientType: PayoutRecipientType
  recipientId: string
  /** Stripe transfer id; empty until paid. */
  transactionId: string
  /** Stripe connected account id; may be empty. */
  accountId: string
  method: string
  amount: number
  currency: string
  status: PayoutStatus
  failureReason?: string
  attempts: number
  jobId?: string
  jobCode?: string
  createdAt: string
  paidAt?: string
}

export interface PayoutListParams extends ListParams {
  status?: PayoutStatus
}
