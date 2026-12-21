import type { ReactNode } from 'react'

import { Skeleton } from '@/core/components/ui/Skeleton'
import { cn } from '@/core/utils/cn'

export interface CountCardProps {
  label: string
  value: ReactNode
  icon: ReactNode
  hint?: ReactNode
  isLoading?: boolean
  className?: string
}

/** Icon + big number + label (company overview). */
export default function CountCard({ label, value, icon, hint, isLoading, className }: CountCardProps) {
  return (
    <div className={cn('flex items-center gap-4 rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900', className)}>
      <span className="grid size-12 shrink-0 place-items-center rounded-xl bg-primary-soft text-primary dark:bg-primary/20">{icon}</span>
      <div className="min-w-0">
        {isLoading ? (
          <div className="space-y-2">
            <Skeleton className="h-7 w-16" />
            <Skeleton className="h-3.5 w-28" />
          </div>
        ) : (
          <>
            <p className="text-2xl font-semibold tracking-tight text-slate-900 dark:text-white">{value}</p>
            <p className="truncate text-sm text-slate-500 dark:text-slate-400">{label}</p>
            {hint && <p className="mt-0.5 truncate text-xs text-slate-400">{hint}</p>}
          </>
        )}
      </div>
    </div>
  )
}
