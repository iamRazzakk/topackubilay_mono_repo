import { Languages } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { LANGUAGES } from '@/core/i18n'
import { useUiStore } from '@/core/store/uiStore'
import { cn } from '@/core/utils/cn'

interface LanguageSwitcherProps {
  /** `onPrimary`: white on the red sidebar; `default`: on a light / dark surface. */
  variant?: 'default' | 'onPrimary'
  className?: string
}

/** EN | FR | NL segmented switch; the choice is saved (ui store) and applied at once. */
export default function LanguageSwitcher({ variant = 'default', className }: LanguageSwitcherProps) {
  const { t } = useTranslation()
  const language = useUiStore((state) => state.language)
  const setLanguage = useUiStore((state) => state.setLanguage)
  const onPrimary = variant === 'onPrimary'

  return (
    <div
      role="radiogroup"
      aria-label={t('common:language.label')}
      className={cn('flex items-center gap-2', onPrimary ? 'px-3 py-1.5 text-white/85' : 'text-slate-600 dark:text-slate-300', className)}
    >
      <Languages className="size-4.5 shrink-0" aria-hidden />
      <div
        className={cn(
          'flex flex-1 rounded-lg p-0.5',
          onPrimary ? 'bg-white/10' : 'bg-slate-100 dark:bg-slate-800',
        )}
      >
        {LANGUAGES.map((entry) => {
          const selected = entry.code === language
          return (
            <button
              key={entry.code}
              type="button"
              role="radio"
              aria-checked={selected}
              title={entry.label}
              onClick={() => setLanguage(entry.code)}
              className={cn(
                'flex-1 rounded-md px-2.5 py-1 text-xs font-semibold transition outline-none focus-visible:ring-2',
                onPrimary
                  ? selected
                    ? 'bg-white text-primary shadow-sm'
                    : 'text-white/80 hover:bg-white/10 hover:text-white focus-visible:ring-white/60'
                  : selected
                    ? 'bg-white text-primary shadow-sm dark:bg-slate-950'
                    : 'hover:text-slate-900 focus-visible:ring-primary/40 dark:hover:text-white',
              )}
            >
              {entry.short}
            </button>
          )
        })}
      </div>
    </div>
  )
}
