import { Skeleton } from '@/core/components/ui/Skeleton'

export default function GrantCardSkeleton() {
  return (
    <div className="rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
      <Skeleton className="h-8 w-32" />
      <Skeleton className="mt-2 h-5 w-48" />
      <Skeleton className="mt-3 h-4 w-full" />
      <div className="mt-4 flex gap-2">
        <Skeleton className="h-6 w-24 rounded-full" />
        <Skeleton className="h-6 w-20 rounded-full" />
      </div>
      <div className="mt-6 flex justify-between border-t border-slate-100 pt-4 dark:border-slate-800">
        <Skeleton className="h-4 w-28" />
        <Skeleton className="h-4 w-20" />
      </div>
    </div>
  )
}
