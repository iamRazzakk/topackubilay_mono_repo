import { ExternalLink, MapPin, Pencil, Tag, Trash2 } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import Badge from '@/core/components/ui/Badge'
import DropdownMenu from '@/core/components/ui/DropdownMenu'
import { formatCurrency, formatDate } from '@/core/utils/format'

import type { Grant } from '../types'

export interface GrantCardProps {
  grant: Grant
  onEdit: (grant: Grant) => void
  onDelete: (grant: Grant) => void
}

export default function GrantCard({ grant, onEdit, onDelete }: GrantCardProps) {
  const { t } = useTranslation('grants')
  return (
    <article className="flex h-full flex-col rounded-2xl border border-slate-200 bg-white p-5 shadow-xs dark:border-slate-800 dark:bg-slate-900">
      <header className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-2xl font-semibold tracking-tight text-primary">{formatCurrency(grant.amount)}</p>
          <h3 className="mt-1 font-semibold text-slate-900 dark:text-white">{grant.title}</h3>
        </div>
        <DropdownMenu
          label={t('card.actionsFor', { title: grant.title })}
          items={[
            { label: t('common:actions.edit'), icon: <Pencil className="size-4" aria-hidden />, onSelect: () => onEdit(grant) },
            { label: t('common:actions.delete'), icon: <Trash2 className="size-4" aria-hidden />, tone: 'danger', onSelect: () => onDelete(grant) },
          ]}
        />
      </header>

      {grant.subtitle && <p className="mt-2 text-sm text-slate-600 dark:text-slate-300">{grant.subtitle}</p>}

      <div className="mt-4 flex flex-1 flex-wrap content-start gap-2">
        <Badge tone="primary">
          <MapPin className="size-3.5" aria-hidden />
          {t(`region.${grant.category}`)}
        </Badge>
        {grant.subsidyFor && (
          <Badge tone="neutral">
            <Tag className="size-3.5" aria-hidden />
            {grant.subsidyFor}
          </Badge>
        )}
      </div>

      <footer className="mt-5 flex items-center justify-between gap-3 border-t border-slate-100 pt-4 text-sm dark:border-slate-800">
        <span className="text-slate-500 dark:text-slate-400">{t('card.added', { date: formatDate(grant.createdAt) })}</span>
        {grant.learnMoreUrl && (
          <a
            href={grant.learnMoreUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-flex items-center gap-1 font-medium text-primary hover:underline"
          >
            {t('card.learnMore')} <ExternalLink className="size-3.5" aria-hidden />
          </a>
        )}
      </footer>
    </article>
  )
}
