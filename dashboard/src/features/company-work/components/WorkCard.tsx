import { CalendarClock, FileText, ImageIcon, MapPin, MessageSquare, UserRound } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import Badge from '@/core/components/ui/Badge'
import Button from '@/core/components/ui/Button'

import type { WorkCardData } from '../workCardProps'

export interface WorkCardProps {
  work: WorkCardData
  onChat: () => void
  onQuote: () => void
  /** A chat or quotation is being opened for this card. */
  isOpening?: boolean
}

export default function WorkCard({ work, onChat, onQuote, isOpening }: WorkCardProps) {
  const { t } = useTranslation('company-work')
  return (
    <article className="flex flex-col overflow-hidden rounded-2xl border border-slate-200 bg-white dark:border-slate-800 dark:bg-slate-900">
      <div className="relative h-36 bg-slate-100 dark:bg-slate-800">
        {work.imageUrl ? (
          <img src={work.imageUrl} alt="" className="size-full object-cover" loading="lazy" />
        ) : (
          <div className="grid size-full place-items-center text-slate-400">
            <ImageIcon className="size-8" aria-hidden />
          </div>
        )}
        <div className="absolute top-3 left-3 flex flex-wrap gap-1.5">
          <Badge tone={work.urgencyTone} className="bg-white/90 dark:bg-slate-900/90">
            {work.urgencyLabel}
          </Badge>
        </div>
        {work.imageCount > 1 && (
          <span className="absolute right-3 bottom-3 rounded-full bg-slate-900/70 px-2 py-0.5 text-[0.6875rem] text-white">
            {t('card.morePhotos', { count: work.imageCount - 1 })}
          </span>
        )}
      </div>

      <div className="flex flex-1 flex-col gap-3 p-4">
        <div>
          <p className="text-xs font-medium text-primary">
            {work.category} · {work.kindLabel}
          </p>
          <h3 className="mt-0.5 line-clamp-2 font-semibold text-slate-900 dark:text-white">{work.title}</h3>
          {work.description && <p className="mt-1 line-clamp-2 text-sm text-slate-500 dark:text-slate-400">{work.description}</p>}
        </div>

        <ul className="space-y-1.5 text-xs text-slate-600 dark:text-slate-300">
          <li className="flex items-center gap-1.5">
            <UserRound className="size-3.5 shrink-0 text-slate-400" aria-hidden />
            <span className="truncate">{work.customerName}</span>
          </li>
          {(work.address || work.distanceLabel) && (
            <li className="flex items-center gap-1.5">
              <MapPin className="size-3.5 shrink-0 text-slate-400" aria-hidden />
              <span className="truncate">{[work.address, work.distanceLabel].filter(Boolean).join(' · ')}</span>
            </li>
          )}
          <li className="flex items-center gap-1.5">
            <CalendarClock className="size-3.5 shrink-0 text-slate-400" aria-hidden />
            <span className="truncate">{work.targetDateLabel ? t('card.targetDate', { date: work.targetDateLabel }) : work.postedLabel}</span>
          </li>
        </ul>

        <div className="mt-auto flex gap-2 pt-1">
          <Button variant="outline-primary" size="sm" className="flex-1" onClick={onChat} disabled={isOpening}>
            <MessageSquare className="size-3.5" aria-hidden />
            {work.conversationId ? t('card.openChat') : t('card.chat')}
          </Button>
          <Button size="sm" className="flex-1" onClick={onQuote} disabled={isOpening}>
            <FileText className="size-3.5" aria-hidden />
            {t('card.quotation')}
          </Button>
        </div>
      </div>
    </article>
  )
}
