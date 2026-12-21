import { useEffect, type ReactNode } from 'react'

import { useUiStore } from '@/core/store/uiStore'

/** Adds / removes the `dark` class on <html>. */
export default function ThemeProvider({ children }: { children: ReactNode }) {
  const theme = useUiStore((state) => state.theme)
  useEffect(() => {
    document.documentElement.classList.toggle('dark', theme === 'dark')
    document.documentElement.style.colorScheme = theme
  }, [theme])
  return <>{children}</>
}
