/** Backend envelope: { success, message, data }. */
export interface ApiResponse<T> {
  success: boolean
  message: string
  data: T
}

export interface PageMeta {
  page: number
  limit: number
  total: number
  totalPages: number
}

/** List endpoints: data = { items, meta }. */
export interface Paginated<T> {
  items: T[]
  meta: PageMeta
}

export interface ListParams {
  page?: number
  limit?: number
  search?: string
}
