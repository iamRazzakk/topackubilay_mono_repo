import type { ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

export interface HeroBannerProps {
  title: ReactNode
  subtitle?: ReactNode
  actions?: ReactNode
  className?: string
}

/** Primary banner at the top of dashboard pages. */
export default function HeroBanner({ title, subtitle, actions, className }: HeroBannerProps) {
  return (
    <section
      className={cn(
        'relative mb-6 overflow-hidden rounded-2xl bg-primary px-6 py-7 text-white sm:px-8 sm:py-9',
        className,
      )}
    >
      <div className="relative z-10 flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className="text-2xl font-semibold tracking-tight sm:text-3xl">{title}</h1>
          {subtitle && <p className="mt-1.5 max-w-2xl text-sm text-white/80 sm:text-base">{subtitle}</p>}
        </div>
        {actions && <div className="flex flex-wrap gap-3">{actions}</div>}
      </div>
      <span aria-hidden className="pointer-events-none absolute -top-16 -right-10 size-56 rounded-full border-[6px] border-white/10" />
      <span aria-hidden className="pointer-events-none absolute -right-24 -bottom-28 size-72 rounded-full border-[6px] border-white/10" />
    </section>
  )
}
