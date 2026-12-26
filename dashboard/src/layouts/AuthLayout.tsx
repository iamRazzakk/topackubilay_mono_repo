import { BadgeCheck, ShieldCheck, Wallet } from 'lucide-react'
import { useTranslation } from 'react-i18next'
import { Outlet } from 'react-router'

import BrandLogo from '@/core/components/BrandLogo'
import LanguageSwitcher from '@/core/components/LanguageSwitcher'
import { env } from '@/core/config/env'
import { cn } from '@/core/utils/cn'

const HIGHLIGHTS = [
  { icon: BadgeCheck, textKey: 'auth.highlightVerify' },
  { icon: Wallet, textKey: 'auth.highlightMoney' },
  { icon: ShieldCheck, textKey: 'auth.highlightModerate' },
]

const RINGS = ['inset-0', 'inset-8', 'inset-16', 'inset-24']
const YEAR = new Date().getFullYear()

export default function AuthLayout() {
  const { t } = useTranslation('nav')
  return (
    <div className="grid min-h-screen lg:grid-cols-[minmax(0,5fr)_minmax(0,6fr)]">
      {/* Brand panel (desktop) */}
      <aside className="relative hidden overflow-hidden bg-primary p-12 text-white lg:flex lg:flex-col">
        <BrandLogo showTagline markClassName="size-11" />

        <div className="relative z-10 my-auto max-w-md">
          <h2 className="text-4xl leading-tight font-semibold tracking-tight">{t('auth.headline')}</h2>
          <p className="mt-4 text-white/80">
            {t('auth.intro')}
          </p>
          <ul className="mt-10 space-y-4">
            {HIGHLIGHTS.map(({ icon: Icon, textKey }) => (
              <li key={textKey} className="flex items-center gap-3 text-white/90">
                <span className="grid size-9 place-items-center rounded-lg bg-white/10">
                  <Icon className="size-4.5" aria-hidden />
                </span>
                {t(textKey)}
              </li>
            ))}
          </ul>
        </div>

        <p className="relative z-10 text-sm text-white/60">© {YEAR} {env.appName}</p>

        <div aria-hidden className="pointer-events-none absolute -right-32 -bottom-32 size-112">
          {RINGS.map((inset) => (
            <span key={inset} className={cn('absolute rounded-full border-[6px] border-white/10', inset)} />
          ))}
        </div>
        <div aria-hidden className="pointer-events-none absolute -top-24 -left-24 size-72 rounded-full bg-white/5" />
      </aside>

      {/* Form side */}
      <main className="flex flex-col px-6 py-10 sm:px-10">
        <div className="flex items-center justify-between gap-4">
          <BrandLogo showTagline className="text-primary lg:invisible" />
          <LanguageSwitcher className="w-44" />
        </div>

        <div className="mx-auto flex w-full max-w-sm flex-1 flex-col justify-center py-10">
          <Outlet />
        </div>
      </main>
    </div>
  )
}
