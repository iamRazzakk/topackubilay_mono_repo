import type { HTMLAttributes, ReactNode } from 'react'

import { cn } from '@/core/utils/cn'

export function Skeleton({ className, ...props }: HTMLAttributes<HTMLDivElement>) {
  return <div aria-hidden className={cn('animate-pulse rounded-md bg-slate-200 dark:bg-slate-800', className)} {...props} />
}

/** Wraps skeletons so screen readers hear "Loading…" once. */
export function LoadingRegion({ label = 'Loading', className, children }: { label?: string; className?: string; children: ReactNode }) {
  return (
    <div role="status" aria-live="polite" aria-label={label} className={className}>
      {children}
    </div>
  )
}

export default Skeleton
