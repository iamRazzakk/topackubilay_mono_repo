import { create } from 'zustand'
import { createJSONStorage, persist } from 'zustand/middleware'

import { STORAGE_KEYS } from '@/core/constants/storageKeys'
import type { User } from '@/types/user'

interface AuthState {
  token: string | null
  refreshToken: string | null
  user: User | null
  setSession: (session: { token: string; refreshToken: string; user: User }) => void
  setUser: (user: User) => void
  logout: () => void
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set) => ({
      token: null,
      refreshToken: null,
      user: null,
      setSession: ({ token, refreshToken, user }) => set({ token, refreshToken, user }),
      setUser: (user) => set({ user }),
      logout: () => set({ token: null, refreshToken: null, user: null }),
    }),
    {
      name: STORAGE_KEYS.auth,
      version: 2,
      storage: createJSONStorage(() => localStorage),
      // Older shapes are dropped: the user signs in again.
      migrate: () => ({ token: null, refreshToken: null, user: null }),
    },
  ),
)
