import { api } from '@/core/api/axiosClient'
import type { ApiResponse, ListParams, Paginated } from '@/core/api/types'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'

import { conversationDetailPath, MESSAGES_PAGE_SIZE } from '../constants'
import type {
  ChatMessage,
  Conversation,
  CreateQuotationBody,
  MarkReadResult,
  MessagesPage,
  Quotation,
  SendQuotationResult,
} from '../types'

export const conversationsApi = {
  async list(params: ListParams): Promise<Paginated<Conversation>> {
    const response = await api.get<ApiResponse<Paginated<Conversation>>>(API_ENDPOINTS.company.conversations, { params })
    return response.data.data
  },
  async detail(conversationId: string): Promise<Conversation> {
    const response = await api.get<ApiResponse<Conversation>>(conversationDetailPath(conversationId))
    return response.data.data
  },
  async messages(conversationId: string, before?: string): Promise<MessagesPage> {
    const response = await api.get<ApiResponse<MessagesPage>>(API_ENDPOINTS.company.messages(conversationId), {
      params: { limit: MESSAGES_PAGE_SIZE, before },
    })
    return response.data.data
  },
  async sendMessage(conversationId: string, text: string): Promise<ChatMessage> {
    const response = await api.post<ApiResponse<ChatMessage>>(API_ENDPOINTS.company.messages(conversationId), { text })
    return response.data.data
  },
  async markRead(conversationId: string): Promise<MarkReadResult> {
    const response = await api.post<ApiResponse<MarkReadResult>>(API_ENDPOINTS.company.read(conversationId))
    return response.data.data
  },
  async createQuotation(conversationId: string, body: CreateQuotationBody): Promise<SendQuotationResult> {
    const response = await api.post<ApiResponse<SendQuotationResult>>(API_ENDPOINTS.company.quotations(conversationId), body)
    return response.data.data
  },
  async withdrawQuotation(conversationId: string, quotationId: string): Promise<Quotation> {
    const response = await api.post<ApiResponse<Quotation>>(API_ENDPOINTS.company.withdrawQuotation(conversationId, quotationId))
    return response.data.data
  },
}
