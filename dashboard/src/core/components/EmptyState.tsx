import { Inbox } from 'lucide-react'
import type { ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

export interface EmptyStateProps {
  title?: string
  description?: ReactNode
  icon?: ReactNode
  action?: ReactNode
  className?: string
}

export default function EmptyState({ title = 'Nothing here yet', description, icon, action, className }: EmptyStateProps) {
  return (
    <div className={cn('flex flex-col items-center justify-center px-6 py-12 text-center', className)}>
      <span className="mb-3 grid size-12 place-items-center rounded-full bg-slate-200/70 text-slate-500 dark:bg-slate-800 dark:text-slate-400">
        {icon ?? <Inbox className="size-5" aria-hidden />}
      </span>
      <p className="font-medium text-slate-900 dark:text-white">{title}</p>
      {description && <p className="mt-1 max-w-sm text-sm text-slate-500 dark:text-slate-400">{description}</p>}
      {action && <div className="mt-4">{action}</div>}
    </div>
  )
}
