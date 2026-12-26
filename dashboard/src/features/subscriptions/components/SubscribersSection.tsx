import { Eye } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useNavigate } from 'react-router'

import { subscriberDetailPath } from '@/app/router/routes'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import DataTable, { type Column } from '@/core/components/DataTable'
import SectionCard from '@/core/components/SectionCard'
import TableSearch from '@/core/components/TableSearch'
import Avatar from '@/core/components/ui/Avatar'
import Button from '@/core/components/ui/Button'
import Select from '@/core/components/ui/Select'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { formatCurrency, formatDate } from '@/core/utils/format'

import { useSubscribers } from '../hooks/useSubscribers'
import { subscriptionStatusGroup } from '../utils/subscriptionStatus'
import SubscriptionStatusBadge from './SubscriptionStatusBadge'
import type { PackageAudience, Subscriber, SubscriberStatusFilter } from '../types'

type AudienceFilter = PackageAudience | 'all'

const AUDIENCES: AudienceFilter[] = ['all', 'customer', 'technician', 'company']
const STATUSES: SubscriberStatusFilter[] = ['active', 'past_due', 'canceled', 'incomplete']

/** Admin: who is subscribed to which package (customers, technicians, companies). */
export default function SubscribersSection() {
  const { t } = useTranslation('subscriptions')
  const navigate = useNavigate()
  const { search, setSearch, setPage, params } = usePagination()
  const [audience, setAudience] = useState<AudienceFilter>('all')
  const [status, setStatus] = useState<SubscriberStatusFilter | ''>('')
  const { data, isLoading, isFetching, error } = useSubscribers({
    ...params,
    audience: audience === 'all' ? undefined : audience,
    status: status || undefined,
  })

  const columns: Column<Subscriber>[] = [
    {
      key: 'user',
      header: t('subscribers.table.subscriber'),
      cell: (row) =>
        row.user ? (
          <div className="flex items-center gap-3">
            <Avatar name={row.user.name} src={row.user.avatar} size="sm" />
            <div className="min-w-0">
              <p className="truncate font-medium text-slate-900 dark:text-white">
                {row.user.name}
                {row.user.deleted && <span className="ml-2 text-xs font-normal text-slate-400">({t('subscribers.deleted')})</span>}
              </p>
              <p className="truncate text-xs text-slate-500 dark:text-slate-400">{row.user.email}</p>
            </div>
          </div>
        ) : (
          '—'
        ),
    },
    {
      key: 'role',
      header: t('subscribers.table.accountType'),
      cell: (row) => (row.user ? t(`common:roles.${row.user.role}`, { defaultValue: row.user.role }) : '—'),
    },
    {
      key: 'package',
      header: t('subscribers.table.package'),
      cell: (row) =>
        row.package ? (
          <div>
            <p className="font-medium text-slate-900 dark:text-white">{row.package.name}</p>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              {formatCurrency(row.package.price)} · {t(`interval.${row.package.interval}`)}
            </p>
          </div>
        ) : (
          '—'
        ),
    },
    {
      key: 'status',
      header: t('common:labels.status'),
      cell: (row) => (
        <div className="flex flex-col items-start gap-1">
          <SubscriptionStatusBadge status={row.status} />
          {row.cancelAtPeriodEnd && subscriptionStatusGroup(row.status) === 'active' && (
            <span className="text-xs text-amber-600 dark:text-amber-400">{t('subscribers.cancelsAtEnd')}</span>
          )}
        </div>
      ),
    },
    { key: 'started', header: t('subscribers.table.started'), cell: (row) => formatDate(row.createdAt) },
    { key: 'renews', header: t('subscribers.table.renews'), cell: (row) => formatDate(row.currentPeriodEnd) },
    {
      key: 'actions',
      header: <span className="sr-only">{t('common:actions.actions')}</span>,
      className: 'w-12 text-right',
      cell: (row) => (
        <Button
          variant="ghost"
          size="icon"
          aria-label={t('subscribers.viewDetails', { name: row.user?.name ?? '' })}
          title={t('common:actions.viewDetails')}
          onClick={(event) => {
            event.stopPropagation()
            navigate(subscriberDetailPath(row.id))
          }}
        >
          <Eye className="size-4" aria-hidden />
        </Button>
      ),
    },
  ]

  return (
    <SectionCard
      title={t('subscribers.title')}
      actions={<TableSearch value={search} onChange={setSearch} placeholder={t('subscribers.searchPlaceholder')} />}
    >
      <div className="mb-4 flex flex-wrap items-center justify-between gap-3">
        <ToggleGroup
          label={t('subscribers.audienceFilter')}
          value={audience}
          options={AUDIENCES.map((value) => ({ value, label: value === 'all' ? t('subscribers.all') : t(`audience.${value}`) }))}
          onChange={(value) => {
            setAudience(value)
            setPage(1)
          }}
        />
        <Select
          aria-label={t('subscribers.statusFilter')}
          containerClassName="w-48"
          value={status}
          onChange={(event) => {
            setStatus(event.target.value as SubscriberStatusFilter | '')
            setPage(1)
          }}
          options={[
            { value: '', label: t('subscribers.allStatuses') },
            ...STATUSES.map((value) => ({ value, label: t(`subscribers.status.${value}`) })),
          ]}
        />
      </div>
      {error && <Alert tone="danger" className="mb-4">{getErrorMessage(error)}</Alert>}
      <DataTable
        columns={columns}
        rows={data?.items}
        rowKey={(row) => row.id}
        isLoading={isLoading}
        isFetching={isFetching}
        meta={data?.meta}
        onPageChange={setPage}
        onRowClick={(row) => navigate(subscriberDetailPath(row.id))}
        emptyTitle={search || status || audience !== 'all' ? t('subscribers.emptyFiltered') : t('subscribers.empty')}
      />
    </SectionCard>
  )
}
