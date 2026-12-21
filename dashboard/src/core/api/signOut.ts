import { queryClient } from '@/app/providers/queryClient'
import { API_ENDPOINTS } from '@/core/constants/apiEndpoints'
import { useAuthStore } from '@/core/store/authStore'

import { api } from './axiosClient'

/** Revokes the session on the server (best effort), then clears local state. */
export async function signOut(): Promise<void> {
  try {
    if (useAuthStore.getState().token) {
      await api.post(API_ENDPOINTS.auth.logout, undefined, { skipAuthRefresh: true, timeout: 5_000 })
    }
  } catch {
    // The local session is cleared anyway.
  }
  useAuthStore.getState().logout()
  queryClient.clear()
}
