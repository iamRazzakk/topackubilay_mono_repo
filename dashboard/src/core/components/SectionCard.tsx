import type { ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

export interface SectionCardProps {
  title?: ReactNode
  description?: ReactNode
  actions?: ReactNode
  className?: string
  bodyClassName?: string
  children: ReactNode
}

/** Gray panel with a title + actions around a table, chart or form. */
export default function SectionCard({ title, description, actions, className, bodyClassName, children }: SectionCardProps) {
  return (
    <section className={cn('rounded-2xl bg-slate-100 p-4 sm:p-5 dark:bg-slate-900/60', className)}>
      {(title || actions) && (
        <div className="mb-4 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
          <div>
            {title && <h2 className="text-lg font-semibold text-slate-900 dark:text-white">{title}</h2>}
            {description && <p className="mt-0.5 text-sm text-slate-500 dark:text-slate-400">{description}</p>}
          </div>
          {actions && <div className="flex flex-wrap items-center gap-2">{actions}</div>}
        </div>
      )}
      <div className={bodyClassName}>{children}</div>
    </section>
  )
}
