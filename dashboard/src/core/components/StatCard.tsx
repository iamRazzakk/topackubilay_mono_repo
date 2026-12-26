import { TrendingDown, TrendingUp } from 'lucide-react'
import type { ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

import { Skeleton } from './ui/Skeleton'
import { formatDecimal } from '@/core/utils/format'

export interface StatCardProps {
  label: string
  value: ReactNode
  icon?: ReactNode
  /** Breakdown under the value, e.g. "12 technicians · 4 companies". */
  hint?: ReactNode
  /** Percent change; positive is green, negative red. */
  trend?: number | null
  isLoading?: boolean
  className?: string
}

export default function StatCard({ label, value, icon, hint, trend, isLoading, className }: StatCardProps) {
  return (
    <div className={cn('rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900', className)}>
      <div className="flex items-start justify-between gap-3">
        <p className="text-sm font-medium text-slate-500 dark:text-slate-400">{label}</p>
        {icon && (
          <span className="grid size-10 shrink-0 place-items-center rounded-xl bg-primary-soft text-primary dark:bg-primary/20">
            {icon}
          </span>
        )}
      </div>
      {isLoading ? (
        <div className="mt-2 space-y-2">
          <Skeleton className="h-8 w-28" />
          <Skeleton className="h-3.5 w-40" />
        </div>
      ) : (
        <>
          <p className="mt-1 text-3xl font-semibold tracking-tight text-slate-900 dark:text-white">{value}</p>
          <div className="mt-2 flex flex-wrap items-center gap-2 text-xs">
            {typeof trend === 'number' && (
              <span className={cn('inline-flex items-center gap-1 font-semibold', trend >= 0 ? 'text-emerald-600' : 'text-danger')}>
                {trend >= 0 ? <TrendingUp className="size-3.5" aria-hidden /> : <TrendingDown className="size-3.5" aria-hidden />}
                {trend >= 0 ? '+' : ''}
                {formatDecimal(trend)}%
              </span>
            )}
            {hint && <span className="text-slate-500 dark:text-slate-400">{hint}</span>}
          </div>
        </>
      )}
    </div>
  )
}
