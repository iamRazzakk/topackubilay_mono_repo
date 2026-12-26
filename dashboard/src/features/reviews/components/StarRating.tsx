import { Star } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'

export default function StarRating({ rating, className }: { rating: number; className?: string }) {
  const { t } = useTranslation('reviews')
  return (
    <span className={cn('inline-flex items-center gap-0.5', className)} aria-label={t('stars', { rating })}>
      {Array.from({ length: 5 }, (_, index) => (
        <Star
          key={index}
          aria-hidden
          className={cn('size-4', index < rating ? 'fill-amber-400 text-amber-400' : 'text-slate-300 dark:text-slate-600')}
        />
      ))}
    </span>
  )
}
