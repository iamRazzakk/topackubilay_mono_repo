import type { BadgeTone } from '@/core/components/ui/Badge'

import type { QuotationStatus } from './types'

export const CONVERSATIONS_PAGE_SIZE = 20
/** Backend default and max are 30 / 100. */
export const MESSAGES_PAGE_SIZE = 30
export const MESSAGE_MAX_LENGTH = 2000

/** Belgian VAT on renovation work: 6% (dwelling older than 10 years, private customer) or 21% (standard). Labels are `conversations` keys. */
export const VAT_RATE_OPTIONS = [
  { value: '21', labelKey: 'form.vatRate21' },
  { value: '6', labelKey: 'form.vatRate6' },
] as const

/** `labelKey` is a `conversations` key, translated at render. */
export const QUOTATION_STATUS: Record<QuotationStatus, { labelKey: string; tone: BadgeTone }> = {
  sent: { labelKey: 'quotation.status.sent', tone: 'warning' },
  accepted: { labelKey: 'quotation.status.accepted', tone: 'success' },
  declined: { labelKey: 'quotation.status.declined', tone: 'danger' },
  withdrawn: { labelKey: 'quotation.status.withdrawn', tone: 'neutral' },
}

/** Not in core/constants/apiEndpoints.ts: GET /conversations/:id (company admins are allowed). */
export const conversationDetailPath = (conversationId: string) => `/conversations/${conversationId}`
/** Not in core/constants/queryKeys.ts. Under ['conversations'] so realtime invalidation reaches it. */
export const conversationDetailKey = (conversationId: string) => ['conversations', 'detail', conversationId] as const
/** Prefix of queryKeys.conversations.list(params) (the key RealtimeProvider invalidates). */
export const CONVERSATION_LIST_KEY = ['conversations', 'list'] as const
