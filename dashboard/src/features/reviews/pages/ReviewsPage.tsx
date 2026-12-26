import { Eye } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import DataTable, { type Column } from '@/core/components/DataTable'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import TableSearch from '@/core/components/TableSearch'
import Button from '@/core/components/ui/Button'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { formatDate } from '@/core/utils/format'

import AppealDetailsModal from '../components/AppealDetailsModal'
import AppealStatusBadge from '../components/AppealStatusBadge'
import StarRating from '../components/StarRating'
import { APPEAL_CATEGORY_LABELS, APPEAL_FILTER_OPTIONS, PARTY_ROLE_LABELS, type AppealFilter } from '../constants'
import { useAppeals } from '../hooks/useAppeals'
import type { ReviewAppeal } from '../types'

function isAppealFilter(value: string | null): value is AppealFilter {
  return APPEAL_FILTER_OPTIONS.some((option) => option.value === value)
}

export default function ReviewsPage() {
  const { t } = useTranslation('reviews')
  const [searchParams, setSearchParams] = useSearchParams()
  const statusParam = searchParams.get('status')
  const filter: AppealFilter = isAppealFilter(statusParam) ? statusParam : 'open'
  const { search, setSearch, setPage, params } = usePagination()
  const { data, isLoading, isFetching, error } = useAppeals({ ...params, status: filter === 'all' ? undefined : filter })
  const [selectedAppeal, setSelectedAppeal] = useState<ReviewAppeal | null>(null)

  const changeFilter = (nextFilter: AppealFilter) =>
    setSearchParams(
      (current) => {
        const next = new URLSearchParams(current)
        if (nextFilter === 'open') next.delete('status')
        else next.set('status', nextFilter)
        next.delete('page')
        return next
      },
      { replace: true },
    )

  const columns: Column<ReviewAppeal>[] = [
    { key: 'code', header: t('table.appeal'), cell: (appeal) => <span className="font-medium text-slate-900 dark:text-white">{appeal.code}</span> },
    {
      key: 'appellant',
      header: t('table.appealedBy'),
      cell: (appeal) => (
        <div className="min-w-0">
          <p className="truncate">{appeal.appellant.name}</p>
          <p className="text-xs text-slate-500 dark:text-slate-400">{PARTY_ROLE_LABELS[appeal.appellant.role] ? t(PARTY_ROLE_LABELS[appeal.appellant.role]) : appeal.appellant.role}</p>
        </div>
      ),
    },
    {
      key: 'category',
      header: t('table.reason'),
      cell: (appeal) => (APPEAL_CATEGORY_LABELS[appeal.category] ? t(APPEAL_CATEGORY_LABELS[appeal.category]) : appeal.category),
    },
    {
      key: 'review',
      header: t('table.review'),
      cell: (appeal) =>
        appeal.review ? (
          <div className="max-w-64">
            <StarRating rating={appeal.review.rating} />
            {appeal.review.text && <p className="mt-0.5 truncate text-xs text-slate-500 dark:text-slate-400">{appeal.review.text}</p>}
          </div>
        ) : (
          <span className="text-slate-400">{t('table.deleted')}</span>
        ),
    },
    { key: 'submitted', header: t('table.submitted'), cell: (appeal) => formatDate(appeal.createdAt) },
    { key: 'status', header: t('common:labels.status'), cell: (appeal) => <AppealStatusBadge status={appeal.status} /> },
    {
      key: 'open',
      header: <span className="sr-only">{t('common:labels.details')}</span>,
      className: 'text-right',
      cell: (appeal) => (
        <Button size="sm" variant="outline-primary" onClick={() => setSelectedAppeal(appeal)}>
          <Eye className="size-3.5" aria-hidden /> {appeal.status === 'open' ? t('table.reviewAction') : t('common:actions.view')}
        </Button>
      ),
    },
  ]

  return (
    <div>
      <HeroBanner title={t('page.title')} subtitle={t('page.subtitle')} />
      <SectionCard
        title={t('page.sectionTitle')}
        actions={<TableSearch value={search} onChange={setSearch} placeholder={t('page.searchPlaceholder')} />}
      >
        <ToggleGroup
          label={t('page.statusFilterLabel')}
          className="mb-4"
          value={filter}
          options={APPEAL_FILTER_OPTIONS.map((option) => ({ value: option.value, label: t(option.label) }))}
          onChange={changeFilter}
        />
        {error && (
          <Alert tone="danger" className="mb-4">
            {getErrorMessage(error)}
          </Alert>
        )}
        <DataTable
          columns={columns}
          rows={data?.items}
          rowKey={(appeal) => appeal.id}
          isLoading={isLoading}
          isFetching={isFetching}
          meta={data?.meta}
          onPageChange={setPage}
          emptyTitle={filter === 'open' ? t('table.emptyOpen') : t('table.emptyAll')}
        />
      </SectionCard>
      <AppealDetailsModal appeal={selectedAppeal} onClose={() => setSelectedAppeal(null)} />
    </div>
  )
}
