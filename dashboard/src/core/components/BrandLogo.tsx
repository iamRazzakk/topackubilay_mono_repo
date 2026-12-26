import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'

export interface BrandLogoProps {
  /** Mark only (sidebar collapsed, favicon-like). */
  markOnly?: boolean
  showTagline?: boolean
  className?: string
  markClassName?: string
}

/** Belwork logo, drawn in currentColor. */
export default function BrandLogo({ markOnly, showTagline, className, markClassName }: BrandLogoProps) {
  const { t } = useTranslation()
  return (
    <span className={cn('inline-flex items-center gap-3', className)}>
      <svg viewBox="0 0 40 40" aria-hidden className={cn('size-9 shrink-0', markClassName)} fill="none">
        <rect x="1.5" y="1.5" width="37" height="37" rx="10" stroke="currentColor" strokeWidth="3" />
        <path
          d="M13 11h8.5a5.5 5.5 0 0 1 3.4 9.83A6 6 0 0 1 22 29H13V11Z"
          stroke="currentColor"
          strokeWidth="3"
          strokeLinejoin="round"
        />
        <path d="M13 20h9" stroke="currentColor" strokeWidth="3" strokeLinecap="round" />
      </svg>
      {!markOnly && (
        <span className="flex flex-col leading-tight">
          <span className="text-lg font-bold tracking-tight">Belwork</span>
          {showTagline && <span className="text-xs opacity-75">{t('common:components.brand.tagline')}</span>}
        </span>
      )}
      {markOnly && <span className="sr-only">Belwork</span>}
    </span>
  )
}
