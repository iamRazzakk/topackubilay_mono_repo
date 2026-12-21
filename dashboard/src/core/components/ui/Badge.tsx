import type { ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

export type BadgeTone = 'neutral' | 'primary' | 'success' | 'warning' | 'danger'

const SOFT: Record<BadgeTone, string> = {
  neutral: 'bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300',
  primary: 'bg-primary-soft text-primary dark:bg-primary/20 dark:text-rose-300',
  success: 'bg-success/12 text-emerald-700 dark:text-emerald-300',
  warning: 'bg-warning/15 text-amber-700 dark:text-amber-300',
  danger: 'bg-danger/12 text-red-700 dark:text-red-300',
}

const OUTLINE: Record<BadgeTone, string> = {
  neutral: 'border-slate-400 text-slate-600 dark:text-slate-300',
  primary: 'border-primary text-primary',
  success: 'border-success text-emerald-700 dark:text-emerald-300',
  warning: 'border-warning text-amber-700 dark:text-amber-300',
  danger: 'border-danger text-red-700 dark:text-red-300',
}

export interface BadgeProps {
  tone?: BadgeTone
  /** soft: tinted pill. outline: uppercase status tag. */
  variant?: 'soft' | 'outline'
  className?: string
  children: ReactNode
}

export default function Badge({ tone = 'neutral', variant = 'soft', className, children }: BadgeProps) {
  return (
    <span
      className={cn(
        'inline-flex items-center gap-1 rounded-full font-medium whitespace-nowrap',
        variant === 'soft' ? cn('px-2.5 py-0.5 text-xs', SOFT[tone]) : cn('border px-2 py-0.5 text-[0.6875rem] tracking-wide uppercase', OUTLINE[tone]),
        className,
      )}
    >
      {children}
    </span>
  )
}
