import axios, { type AxiosError, type InternalAxiosRequestConfig } from 'axios'

import { env } from '@/core/config/env'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import { useAuthStore } from '@/core/store/authStore'
import type { User } from '@/types/user'

import type { ApiResponse } from './types'

export const api = axios.create({
  baseURL: env.apiUrl,
  timeout: 20_000,
  headers: { Accept: 'application/json' },
})

api.interceptors.request.use((config) => {
  const token = useAuthStore.getState().token
  if (token && !config.headers.Authorization) config.headers.Authorization = `Bearer ${token}`
  return config
})

interface SessionPayload {
  token: string
  refreshToken: string
  user: User
}

/** One refresh shared by every request that failed with 401 at the same time. */
let refreshInFlight: Promise<string | null> | null = null

async function renewSession(): Promise<string | null> {
  const refreshToken = useAuthStore.getState().refreshToken
  if (!refreshToken) return null
  try {
    const response = await api.post<ApiResponse<SessionPayload>>(
      API_ENDPOINTS.auth.refresh,
      { refreshToken },
      { skipAuthRefresh: true },
    )
    const session = response.data.data
    useAuthStore.getState().setSession(session)
    return session.token
  } catch {
    return null
  }
}

function forceSignOut() {
  useAuthStore.getState().logout()
  if (!window.location.pathname.startsWith('/login')) {
    const from = window.location.pathname + window.location.search
    window.location.assign(`/login?from=${encodeURIComponent(from)}`)
  }
}

api.interceptors.response.use(
  (response) => response,
  async (error: AxiosError) => {
    const original = error.config as InternalAxiosRequestConfig | undefined
    const shouldRefresh =
      error.response?.status === 401 &&
      original &&
      !original.skipAuthRefresh &&
      !original.isRetryAfterRefresh &&
      useAuthStore.getState().token

    if (!shouldRefresh || !original) throw error

    refreshInFlight ??= renewSession().finally(() => {
      refreshInFlight = null
    })
    const newToken = await refreshInFlight
    if (!newToken) {
      forceSignOut()
      throw error
    }
    original.isRetryAfterRefresh = true
    original.headers.Authorization = `Bearer ${newToken}`
    return api(original)
  },
)
