import { ChevronLeft, ChevronRight } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'
import { formatNumber } from '@/core/utils/format'

export interface PaginationProps {
  page: number
  totalPages: number
  onPageChange: (page: number) => void
  total?: number
  tone?: 'neutral' | 'primary'
  className?: string
}

/** 1 … 4 5 6 … 20 */
function pageList(page: number, totalPages: number): Array<number | 'gap'> {
  if (totalPages <= 7) return Array.from({ length: totalPages }, (_, index) => index + 1)
  const pages = new Set([1, totalPages, page - 1, page, page + 1])
  const sorted = [...pages].filter((value) => value >= 1 && value <= totalPages).sort((a, b) => a - b)
  const result: Array<number | 'gap'> = []
  sorted.forEach((value, index) => {
    if (index > 0 && value - sorted[index - 1] > 1) result.push('gap')
    result.push(value)
  })
  return result
}

export default function Pagination({ page, totalPages, onPageChange, total, tone = 'neutral', className }: PaginationProps) {
  const { t } = useTranslation()
  if (totalPages <= 1 && total === undefined) return null
  const activeClass = tone === 'primary' ? 'bg-primary text-white' : 'bg-slate-900 text-white dark:bg-white dark:text-slate-900'
  const itemClass =
    'grid h-8 min-w-8 place-items-center rounded-lg px-2 text-sm font-medium transition disabled:opacity-40 disabled:hover:bg-transparent'

  return (
    <nav aria-label={t('common:components.pagination.label')} className={cn('flex flex-wrap items-center justify-between gap-3', className)}>
      <p className="text-sm text-slate-500 dark:text-slate-400">{total !== undefined && t('common:components.pagination.total', { total: formatNumber(total) })}</p>
      {totalPages > 1 && (
        <div className="flex items-center gap-1">
          <button
            type="button"
            aria-label={t('common:components.pagination.previousPage')}
            disabled={page <= 1}
            onClick={() => onPageChange(page - 1)}
            className={cn(itemClass, 'hover:bg-slate-200 dark:hover:bg-slate-800')}
          >
            <ChevronLeft className="size-4" aria-hidden />
          </button>
          {pageList(page, totalPages).map((item, index) =>
            item === 'gap' ? (
              <span key={`gap-${index}`} className="px-1 text-slate-400">
                …
              </span>
            ) : (
              <button
                key={item}
                type="button"
                aria-current={item === page ? 'page' : undefined}
                onClick={() => onPageChange(item)}
                className={cn(itemClass, item === page ? activeClass : 'text-slate-600 hover:bg-slate-200 dark:text-slate-300 dark:hover:bg-slate-800')}
              >
                {item}
              </button>
            ),
          )}
          <button
            type="button"
            aria-label={t('common:components.pagination.nextPage')}
            disabled={page >= totalPages}
            onClick={() => onPageChange(page + 1)}
            className={cn(itemClass, 'hover:bg-slate-200 dark:hover:bg-slate-800')}
          >
            <ChevronRight className="size-4" aria-hidden />
          </button>
        </div>
      )}
    </nav>
  )
}
