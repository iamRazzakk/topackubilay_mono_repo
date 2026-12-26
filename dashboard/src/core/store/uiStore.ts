import { create } from 'zustand'
import { createJSONStorage, persist } from 'zustand/middleware'

import { STORAGE_KEYS } from '@/core/constants/storageKeys'
import i18n, { type LanguageCode } from '@/core/i18n'

export type Theme = 'light' | 'dark'

interface UiState {
  theme: Theme
  /** Interface language (en / fr / nl); i18n reads the saved value at start-up. */
  language: LanguageCode
  sidebarOpen: boolean
  isAccountModalOpen: boolean
  toggleTheme: () => void
  setLanguage: (language: LanguageCode) => void
  setSidebarOpen: (open: boolean) => void
  openAccountModal: () => void
  closeAccountModal: () => void
}

const prefersDark = typeof window !== 'undefined' && window.matchMedia?.('(prefers-color-scheme: dark)').matches

export const useUiStore = create<UiState>()(
  persist(
    (set) => ({
      theme: prefersDark ? 'dark' : 'light',
      language: i18n.language as LanguageCode,
      sidebarOpen: false,
      isAccountModalOpen: false,
      toggleTheme: () => set((state) => ({ theme: state.theme === 'dark' ? 'light' : 'dark' })),
      setLanguage: (language) => {
        void i18n.changeLanguage(language)
        set({ language })
      },
      setSidebarOpen: (sidebarOpen) => set({ sidebarOpen }),
      openAccountModal: () => set({ isAccountModalOpen: true }),
      closeAccountModal: () => set({ isAccountModalOpen: false }),
    }),
    {
      name: STORAGE_KEYS.ui,
      storage: createJSONStorage(() => localStorage),
      partialize: (state) => ({ theme: state.theme, language: state.language }),
    },
  ),
)
