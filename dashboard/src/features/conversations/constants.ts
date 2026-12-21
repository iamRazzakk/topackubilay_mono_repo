import type { BadgeTone } from '@/core/components/ui/Badge'

import type { QuotationStatus } from './types'

export const CONVERSATIONS_PAGE_SIZE = 20
/** Backend default and max are 30 / 100. */
export const MESSAGES_PAGE_SIZE = 30
export const MESSAGE_MAX_LENGTH = 2000

/** Belgian VAT on renovation work: 6% (dwelling older than 10 years, private customer) or 21% (standard). */
export const VAT_RATE_OPTIONS = [
  { value: '21', label: '21% (standard rate)' },
  { value: '6', label: '6% (renovation of a home older than 10 years)' },
]

export const QUOTATION_STATUS: Record<QuotationStatus, { label: string; tone: BadgeTone }> = {
  sent: { label: 'Sent', tone: 'warning' },
  accepted: { label: 'Accepted', tone: 'success' },
  declined: { label: 'Declined', tone: 'danger' },
  withdrawn: { label: 'Withdrawn', tone: 'neutral' },
}

/** Not in core/constants/apiEndpoints.ts: GET /conversations/:id (company admins are allowed). */
export const conversationDetailPath = (conversationId: string) => `/conversations/${conversationId}`
/** Not in core/constants/queryKeys.ts. Under ['conversations'] so realtime invalidation reaches it. */
export const conversationDetailKey = (conversationId: string) => ['conversations', 'detail', conversationId] as const
/** Prefix of queryKeys.conversations.list(params) (the key RealtimeProvider invalidates). */
export const CONVERSATION_LIST_KEY = ['conversations', 'list'] as const
