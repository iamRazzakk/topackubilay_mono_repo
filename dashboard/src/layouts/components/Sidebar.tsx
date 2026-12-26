import { LogOut, Moon, Sun, X } from 'lucide-react'
import { useEffect, useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, NavLink, useLocation, useNavigate } from 'react-router'

import { ROUTES } from '@/app/router/routes'
import { signOut } from '@/core/api/signOut'
import BrandLogo from '@/core/components/BrandLogo'
import ConfirmDialog from '@/core/components/ConfirmDialog'
import LanguageSwitcher from '@/core/components/LanguageSwitcher'
import Avatar from '@/core/components/ui/Avatar'
import { useAuthStore } from '@/core/store/authStore'
import { useUiStore } from '@/core/store/uiStore'
import { cn } from '@/core/utils/cn'
import ProfileModal from '@/features/profile/components/ProfileModal'

import { NAV_ITEMS_BY_ROLE } from './navConfig'

export default function Sidebar() {
  const { t } = useTranslation('nav')
  const user = useAuthStore((state) => state.user)
  const { theme, toggleTheme, sidebarOpen, setSidebarOpen, openAccountModal } = useUiStore()
  const location = useLocation()
  const navigate = useNavigate()
  const [isConfirmingLogout, setConfirmingLogout] = useState(false)
  const [isSigningOut, setSigningOut] = useState(false)

  const isCompanyAdmin = user?.role === 'company_admin'
  const items = NAV_ITEMS_BY_ROLE[isCompanyAdmin ? 'company_admin' : 'admin']

  // Close the mobile drawer after navigating.
  useEffect(() => {
    setSidebarOpen(false)
  }, [location.pathname, setSidebarOpen])

  const logout = async () => {
    setSigningOut(true)
    await signOut()
    navigate(ROUTES.LOGIN, { replace: true })
  }

  const userBlock = (
    <span className="flex min-w-0 items-center gap-3">
      <Avatar name={user?.name} src={user?.avatar} size="sm" className="bg-white/15 text-white" />
      <span className="min-w-0 text-left">
        <span className="block truncate text-sm font-medium">{user?.name ?? t('sidebar.account')}</span>
        <span className="block truncate text-xs text-white/70">{user?.email}</span>
      </span>
    </span>
  )

  return (
    <>
      {sidebarOpen && (
        <div aria-hidden className="fixed inset-0 z-30 bg-slate-950/50 lg:hidden" onClick={() => setSidebarOpen(false)} />
      )}
      <aside
        aria-label={t('sidebar.mainNavigation')}
        className={cn(
          'fixed inset-y-0 left-0 z-40 flex w-64 flex-col bg-primary text-white transition-transform lg:translate-x-0',
          sidebarOpen ? 'translate-x-0' : '-translate-x-full',
        )}
      >
        <div className="flex items-center justify-between px-5 py-5">
          <Link to={isCompanyAdmin ? ROUTES.COMPANY_OVERVIEW : ROUTES.OVERVIEW} className="rounded-lg outline-none focus-visible:ring-2 focus-visible:ring-white/60">
            <BrandLogo />
          </Link>
          <button
            type="button"
            aria-label={t('sidebar.closeMenu')}
            onClick={() => setSidebarOpen(false)}
            className="grid size-8 place-items-center rounded-lg hover:bg-white/15 lg:hidden"
          >
            <X className="size-4.5" aria-hidden />
          </button>
        </div>

        <nav className="flex-1 space-y-1 overflow-y-auto px-3 py-2">
          {items.map((item) => (
            <NavLink
              key={item.to}
              to={item.to}
              end={item.end}
              className={({ isActive }) =>
                cn(
                  'flex items-center gap-3 rounded-xl px-3 py-2.5 text-sm font-medium transition outline-none focus-visible:ring-2 focus-visible:ring-white/60',
                  isActive ? 'bg-white text-primary shadow-sm' : 'text-white/85 hover:bg-white/10 hover:text-white',
                )
              }
            >
              <item.icon className="size-4.5 shrink-0" aria-hidden />
              {t(item.labelKey)}
            </NavLink>
          ))}
        </nav>

        <div className="space-y-1 border-t border-white/15 px-3 py-4">
          {isCompanyAdmin ? (
            <button type="button" onClick={openAccountModal} className="w-full rounded-xl px-3 py-2 hover:bg-white/10">
              {userBlock}
            </button>
          ) : (
            <Link to={ROUTES.PROFILE} className="block rounded-xl px-3 py-2 hover:bg-white/10">
              {userBlock}
            </Link>
          )}
          <LanguageSwitcher variant="onPrimary" />
          <button
            type="button"
            onClick={toggleTheme}
            className="flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-sm text-white/85 hover:bg-white/10 hover:text-white"
          >
            {theme === 'dark' ? <Sun className="size-4.5" aria-hidden /> : <Moon className="size-4.5" aria-hidden />}
            {theme === 'dark' ? t('sidebar.lightMode') : t('sidebar.darkMode')}
          </button>
          <button
            type="button"
            onClick={() => setConfirmingLogout(true)}
            className="flex w-full items-center gap-3 rounded-xl px-3 py-2.5 text-sm text-white/85 hover:bg-white/10 hover:text-white"
          >
            <LogOut className="size-4.5" aria-hidden />
            {t('sidebar.logOut')}
          </button>
        </div>
      </aside>

      <ConfirmDialog
        open={isConfirmingLogout}
        onClose={() => setConfirmingLogout(false)}
        onConfirm={logout}
        title={t('sidebar.logOutTitle')}
        description={t('sidebar.logOutDescription')}
        confirmLabel={t('sidebar.logOut')}
        tone="danger"
        isLoading={isSigningOut}
      />
      {isCompanyAdmin && <ProfileModal />}
    </>
  )
}
