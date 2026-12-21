import { Skeleton } from '@/core/components/ui/Skeleton'

export default function PackageCardSkeleton() {
  return (
    <div className="rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
      <Skeleton className="h-5 w-24 rounded-full" />
      <Skeleton className="mt-3 h-6 w-40" />
      <Skeleton className="mt-4 h-9 w-32" />
      <div className="mt-5 space-y-2.5">
        <Skeleton className="h-4 w-full" />
        <Skeleton className="h-4 w-5/6" />
        <Skeleton className="h-4 w-2/3" />
      </div>
      <div className="mt-6 flex items-center justify-between border-t border-slate-100 pt-4 dark:border-slate-800">
        <Skeleton className="h-4 w-32" />
        <Skeleton className="size-8 rounded-full" />
      </div>
    </div>
  )
}
