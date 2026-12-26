import type { ReactNode } from 'react'
import { useTranslation } from 'react-i18next'

import type { PageMeta } from '@/core/api/types'
import { cn } from '@/core/utils/cn'

import EmptyState from './EmptyState'
import Pagination from './Pagination'
import { LoadingRegion, Skeleton } from './ui/Skeleton'

export interface Column<T> {
  key: string
  header: ReactNode
  cell: (row: T, index: number) => ReactNode
  className?: string
  headerClassName?: string
}

export interface DataTableProps<T> {
  columns: Column<T>[]
  rows: T[] | undefined
  rowKey: (row: T) => string
  isLoading?: boolean
  /** Dims the rows while a new page / search loads over old data. */
  isFetching?: boolean
  skeletonRows?: number
  emptyTitle?: string
  emptyDescription?: ReactNode
  meta?: PageMeta
  onPageChange?: (page: number) => void
  onRowClick?: (row: T) => void
  className?: string
}

export default function DataTable<T>({
  columns,
  rows,
  rowKey,
  isLoading,
  isFetching,
  skeletonRows = 6,
  emptyTitle,
  emptyDescription,
  meta,
  onPageChange,
  onRowClick,
  className,
}: DataTableProps<T>) {
  const { t } = useTranslation()
  const showSkeleton = isLoading && !rows
  const isEmpty = !showSkeleton && (!rows || rows.length === 0)

  return (
    <div className={cn('space-y-4', className)}>
      <div className="overflow-x-auto rounded-xl border border-slate-200 bg-white dark:border-slate-800 dark:bg-slate-900">
        <table className="w-full min-w-[40rem] text-left text-sm">
          <thead className="border-b border-slate-200 bg-slate-50 text-xs font-semibold tracking-wide text-slate-500 uppercase dark:border-slate-800 dark:bg-slate-900 dark:text-slate-400">
            <tr>
              {columns.map((column) => (
                <th key={column.key} scope="col" className={cn('px-4 py-3 whitespace-nowrap', column.headerClassName)}>
                  {column.header}
                </th>
              ))}
            </tr>
          </thead>
          {showSkeleton ? (
            <tbody>
              {Array.from({ length: skeletonRows }, (_, rowIndex) => (
                <tr key={rowIndex} className="border-b border-slate-100 last:border-0 dark:border-slate-800">
                  {columns.map((column) => (
                    <td key={column.key} className="px-4 py-3.5">
                      <Skeleton className="h-4 w-full max-w-40" />
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          ) : (
            <tbody className={cn('transition-opacity', isFetching && 'opacity-60')}>
              {rows?.map((row, index) => (
                <tr
                  key={rowKey(row)}
                  onClick={onRowClick ? () => onRowClick(row) : undefined}
                  className={cn(
                    'border-b border-slate-100 last:border-0 dark:border-slate-800',
                    onRowClick && 'cursor-pointer hover:bg-slate-50 dark:hover:bg-slate-800/50',
                  )}
                >
                  {columns.map((column) => (
                    <td key={column.key} className={cn('px-4 py-3 align-middle text-slate-700 dark:text-slate-200', column.className)}>
                      {column.cell(row, index)}
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          )}
        </table>
        {showSkeleton && <LoadingRegion label={t('common:components.loading.table')} className="sr-only">{t('common:components.loading.label')}</LoadingRegion>}
        {isEmpty && <EmptyState title={emptyTitle ?? t('common:table.noResults')} description={emptyDescription} />}
      </div>
      {meta && onPageChange && meta.totalPages > 1 && (
        <Pagination page={meta.page} totalPages={meta.totalPages} total={meta.total} onPageChange={onPageChange} />
      )}
    </div>
  )
}
