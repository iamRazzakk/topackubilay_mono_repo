import { AlertCircle, CheckCircle2, Info } from 'lucide-react'
import type { ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

export interface AlertProps {
  tone?: 'danger' | 'success' | 'info' | 'warning'
  title?: ReactNode
  className?: string
  children?: ReactNode
}

const TONES = {
  danger: 'border-danger/30 bg-danger/8 text-red-800 dark:text-red-200',
  success: 'border-success/30 bg-success/8 text-emerald-800 dark:text-emerald-200',
  info: 'border-sky-300/60 bg-sky-50 text-sky-900 dark:border-sky-800 dark:bg-sky-950/40 dark:text-sky-100',
  warning: 'border-warning/40 bg-warning/10 text-amber-900 dark:text-amber-100',
}

const ICONS = { danger: AlertCircle, success: CheckCircle2, info: Info, warning: AlertCircle }

export default function Alert({ tone = 'info', title, className, children }: AlertProps) {
  const Icon = ICONS[tone]
  return (
    <div role={tone === 'danger' ? 'alert' : 'status'} className={cn('flex gap-3 rounded-xl border px-4 py-3 text-sm', TONES[tone], className)}>
      <Icon className="mt-0.5 size-4 shrink-0" aria-hidden />
      <div className="min-w-0">
        {title && <p className="font-semibold">{title}</p>}
        {children && <div className={cn(title && 'mt-0.5')}>{children}</div>}
      </div>
    </div>
  )
}
