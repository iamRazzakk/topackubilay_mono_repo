/** Shapes returned by backend/src/modules/chat/chat.service.ts and quotations/quotation.presenter.ts. */

export type ChatSide = 'customer' | 'provider'

export interface Counterpart {
  type: 'customer' | 'technician' | 'company'
  id: string
  name: string
  avatar?: string
  profession?: string
}

export interface Conversation {
  id: string
  title: string
  category?: string
  assetId?: string
  jobId?: string
  lastMessage: { text: string; createdAt: string } | null
  unreadCount: number
  updatedAt: string
  counterpart: Counterpart
}

export type QuotationStatus = 'sent' | 'accepted' | 'declined' | 'withdrawn'

/** Amounts in euros. */
export interface Quotation {
  id: string
  title: string
  description?: string
  laborHours: number
  hourlyRate: number
  partsPrice: number
  materialCost: number
  vatRate: number
  laborTotal: number
  subtotal: number
  vatAmount: number
  total: number
  currency: string
  status: QuotationStatus
  conversationId: string
  assetId?: string
  customerId: string
  provider: { type: 'technician' | 'company'; id: string }
  jobId?: string
  respondedAt?: string
  createdAt: string
}

export interface MessageAttachment {
  key: string
  name?: string
  contentType?: string
  url: string
}

export interface ChatMessage {
  id: string
  conversationId: string
  sender: ChatSide
  senderId: string
  senderName: string
  text: string
  quotation?: Quotation
  attachments: MessageAttachment[]
  isRead: boolean
  readAt?: string
  createdAt: string
}

/** GET …/messages: cursor page, chronological inside the page; nextCursor loads older messages. */
export interface MessagesPage {
  items: ChatMessage[]
  nextCursor: string | null
}

export interface MarkReadResult {
  conversationId: string
  side: ChatSide
  readAt: string
  unreadCount: number
}

/** POST /company/conversations/:id/quotations body (quotations.schemas.ts createQuotationBody). */
export interface CreateQuotationBody {
  title?: string
  description?: string
  laborHours: number
  hourlyRate: number
  partsPrice: number
  materialCost: number
  vatRate: 6 | 21
}

export interface SendQuotationResult {
  quotation: Quotation
  message: ChatMessage
}
