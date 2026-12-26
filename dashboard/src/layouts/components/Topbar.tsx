import { Menu } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import BrandLogo from '@/core/components/BrandLogo'
import { useUiStore } from '@/core/store/uiStore'

/** Mobile only: menu button + app name. */
export default function Topbar() {
  const { t } = useTranslation('nav')
  const setSidebarOpen = useUiStore((state) => state.setSidebarOpen)
  return (
    <header className="sticky top-0 z-20 flex items-center gap-3 border-b border-slate-200 bg-white/90 px-4 py-3 backdrop-blur lg:hidden dark:border-slate-800 dark:bg-slate-950/90">
      <button
        type="button"
        aria-label={t('sidebar.openMenu')}
        onClick={() => setSidebarOpen(true)}
        className="grid size-9 place-items-center rounded-lg text-slate-700 hover:bg-slate-100 dark:text-slate-200 dark:hover:bg-slate-800"
      >
        <Menu className="size-5" aria-hidden />
      </button>
      <BrandLogo className="text-primary" markClassName="size-7" />
    </header>
  )
}
