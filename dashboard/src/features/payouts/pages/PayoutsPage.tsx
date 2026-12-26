import { RotateCw } from 'lucide-react'
import { useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import DataTable, { type Column } from '@/core/components/DataTable'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import TableSearch from '@/core/components/TableSearch'
import Badge from '@/core/components/ui/Badge'
import Button from '@/core/components/ui/Button'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { formatCurrency, formatDateTime } from '@/core/utils/format'

import CopyableId from '../components/CopyableId'
import PayoutStatusBadge from '../components/PayoutStatusBadge'
import { PAYOUT_STATUS_FILTERS, type PayoutStatusFilter } from '../constants'
import { usePayouts, useRetryPayout } from '../hooks/usePayouts'
import type { Payout, PayoutStatus } from '../types'

const isStatus = (value: string | null): value is PayoutStatus => value === 'pending' || value === 'paid' || value === 'failed'

export default function PayoutsPage() {
  const { t } = useTranslation('payouts')
  const { search, setSearch, setPage, params } = usePagination(10)
  const [searchParams, setSearchParams] = useSearchParams()
  const statusParam = searchParams.get('status')
  const status: PayoutStatusFilter = isStatus(statusParam) ? statusParam : 'all'

  const payouts = usePayouts({ ...params, status: status === 'all' ? undefined : status })
  const retryPayout = useRetryPayout()

  const changeStatus = (next: PayoutStatusFilter) =>
    setSearchParams(
      (current) => {
        const updated = new URLSearchParams(current)
        if (next === 'all') updated.delete('status')
        else updated.set('status', next)
        updated.delete('page')
        return updated
      },
      { replace: true },
    )

  const columns: Column<Payout>[] = [
    {
      key: 'transaction',
      header: t('table.transactionId'),
      cell: (payout) => <CopyableId value={payout.transactionId} label={t('table.transactionId')} />,
    },
    {
      key: 'recipient',
      header: t('table.recipient'),
      cell: (payout) => (
        <div className="min-w-0">
          <p className="font-medium text-slate-900 dark:text-white">{payout.recipientName}</p>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            {payout.recipientType === 'company' ? t('common:labels.company') : t('common:roles.technician')}
          </p>
        </div>
      ),
    },
    {
      key: 'account',
      header: t('table.stripeAccount'),
      cell: (payout) => <CopyableId value={payout.accountId} label={t('table.accountId')} />,
    },
    {
      key: 'job',
      header: t('table.job'),
      cell: (payout) => (payout.jobCode ? <Badge tone="neutral">{payout.jobCode}</Badge> : <span className="text-slate-400">—</span>),
    },
    {
      key: 'amount',
      header: t('common:labels.amount'),
      cell: (payout) => <span className="font-semibold tabular-nums">{formatCurrency(payout.amount, payout.currency)}</span>,
    },
    { key: 'method', header: t('table.method'), cell: (payout) => payout.method },
    {
      key: 'date',
      header: t('common:labels.date'),
      cell: (payout) => (
        <div className="whitespace-nowrap">
          <p>{formatDateTime(payout.createdAt)}</p>
          {payout.paidAt && <p className="text-xs text-slate-500 dark:text-slate-400">{t('table.paidAt', { date: formatDateTime(payout.paidAt) })}</p>}
        </div>
      ),
    },
    {
      key: 'status',
      header: t('common:labels.status'),
      cell: (payout) => (
        <div className="space-y-1">
          <PayoutStatusBadge status={payout.status} />
          {payout.status === 'failed' && payout.failureReason && (
            <p className="max-w-56 text-xs text-red-700 dark:text-red-300" title={payout.failureReason}>
              {payout.failureReason}
            </p>
          )}
        </div>
      ),
    },
    {
      key: 'actions',
      header: <span className="sr-only">{t('common:actions.actions')}</span>,
      className: 'text-right',
      cell: (payout) =>
        payout.status === 'failed' ? (
          <Button
            size="sm"
            variant="outline-primary"
            onClick={() => retryPayout.mutate(payout.id)}
            isLoading={retryPayout.isPending && retryPayout.variables === payout.id}
            disabled={retryPayout.isPending}
            title={t('table.attempts', { count: payout.attempts })}
          >
            {!(retryPayout.isPending && retryPayout.variables === payout.id) && <RotateCw className="size-3.5" aria-hidden />}
            {t('table.retry')}
          </Button>
        ) : null,
    },
  ]

  return (
    <>
      <HeroBanner title={t('page.title')} subtitle={t('page.subtitle')} />

      <SectionCard
        title={t('page.sectionTitle')}
        actions={
          <>
            <ToggleGroup
              label={t('page.filterLabel')}
              value={status}
              options={PAYOUT_STATUS_FILTERS.map((option) => ({ value: option.value, label: t(option.label) }))}
              onChange={changeStatus}
            />
            <TableSearch value={search} onChange={setSearch} placeholder={t('page.searchPlaceholder')} />
          </>
        }
      >
        {payouts.isError ? (
          <Alert tone="danger">{getErrorMessage(payouts.error)}</Alert>
        ) : (
          <DataTable
            columns={columns}
            rows={payouts.data?.items}
            rowKey={(payout) => payout.id}
            isLoading={payouts.isLoading}
            isFetching={payouts.isPlaceholderData}
            emptyTitle={t('table.emptyTitle')}
            emptyDescription={search || status !== 'all' ? t('table.emptyFiltered') : t('table.emptyDefault')}
            meta={payouts.data?.meta}
            onPageChange={setPage}
          />
        )}
      </SectionCard>
    </>
  )
}
