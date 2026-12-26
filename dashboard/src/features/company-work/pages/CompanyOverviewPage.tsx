import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useNavigate } from 'react-router'

import { companyMessagesPath } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import Pagination from '@/core/components/Pagination'
import SectionCard from '@/core/components/SectionCard'
import TableSearch from '@/core/components/TableSearch'
import { LoadingRegion } from '@/core/components/ui/Skeleton'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { useAuthStore } from '@/core/store/authStore'
import { toast } from '@/core/store/toastStore'
import { cn } from '@/core/utils/cn'
import QuotationFormModal from '@/features/conversations/components/QuotationFormModal'
import PayoutSetupCard from '@/features/payments/components/PayoutSetupCard'

import CompanyStatsGrid from '../components/CompanyStatsGrid'
import WorkCard from '../components/WorkCard'
import WorkCardSkeleton from '../components/WorkCardSkeleton'
import { WORK_KIND_FILTERS, WORK_PAGE_SIZE } from '../constants'
import { useCompanyStats } from '../hooks/useCompanyStats'
import { useCompanyWork, useOpenWorkConversation } from '../hooks/useCompanyWork'
import type { WorkKind } from '../types'
import { toWorkCardProps } from '../workCardProps'

type KindFilter = WorkKind | 'all'

interface QuotationTarget {
  conversationId: string
  title: string
}

export default function CompanyOverviewPage() {
  const { t } = useTranslation('company-work')
  const navigate = useNavigate()
  const userName = useAuthStore((state) => state.user?.name)
  const { page, search, setPage, setSearch } = usePagination(WORK_PAGE_SIZE)
  const [kind, setKind] = useState<KindFilter>('all')
  const statsQuery = useCompanyStats()
  const workQuery = useCompanyWork({ page, limit: WORK_PAGE_SIZE, search: search || undefined, kind: kind === 'all' ? undefined : kind })
  const openConversation = useOpenWorkConversation()
  const [openingId, setOpeningId] = useState<string | null>(null)
  const [quotationTarget, setQuotationTarget] = useState<QuotationTarget | null>(null)

  /** Existing thread id, or opens one for the request. */
  const conversationFor = async (workId: string, existing: string | null): Promise<string | null> => {
    if (existing) return existing
    setOpeningId(workId)
    try {
      const conversation = await openConversation.mutateAsync(workId)
      return conversation.id
    } catch (error) {
      toast.error(getErrorMessage(error))
      return null
    } finally {
      setOpeningId(null)
    }
  }

  const items = workQuery.data?.items
  const meta = workQuery.data?.meta

  return (
    <div className="space-y-6">
      <HeroBanner
        className="mb-0"
        title={userName ? t('page.welcome', { name: userName.split(' ')[0] }) : t('page.title')}
        subtitle={t('page.subtitle')}
      />

      {statsQuery.error && <Alert tone="danger">{getErrorMessage(statsQuery.error)}</Alert>}
      <CompanyStatsGrid stats={statsQuery.data} isLoading={statsQuery.isLoading} />

      <PayoutSetupCard />

      <SectionCard
        title={t('work.title')}
        description={t('work.description')}
        actions={<TableSearch value={search} onChange={setSearch} placeholder={t('work.searchPlaceholder')} />}
      >
        <ToggleGroup
          label={t('work.typeLabel')}
          className="mb-4"
          value={kind}
          options={WORK_KIND_FILTERS.map((filter) => ({ value: filter.value, label: t(filter.labelKey) }))}
          onChange={(value) => {
            setKind(value)
            setPage(1)
          }}
        />
        {workQuery.error && (
          <Alert tone="danger" className="mb-4">
            {getErrorMessage(workQuery.error)}
          </Alert>
        )}

        {workQuery.isLoading && !items ? (
          <LoadingRegion label={t('work.loading')} className="grid gap-4 sm:grid-cols-2 xl:grid-cols-3 desk:grid-cols-4">
            {Array.from({ length: 4 }, (_, index) => (
              <WorkCardSkeleton key={index} />
            ))}
          </LoadingRegion>
        ) : !items?.length ? (
          <EmptyState
            title={search ? t('work.noMatches') : t('work.noRequests')}
            description={t('work.emptyDescription')}
          />
        ) : (
          <div
            className={cn(
              'grid gap-4 transition-opacity sm:grid-cols-2 xl:grid-cols-3 desk:grid-cols-4',
              workQuery.isFetching && 'opacity-60',
            )}
          >
            {items.map((work) => {
              const card = toWorkCardProps(work)
              return (
                <WorkCard
                  key={work.id}
                  work={card}
                  isOpening={openingId === work.id}
                  onChat={async () => {
                    const conversationId = await conversationFor(work.id, work.conversationId)
                    if (conversationId) navigate(companyMessagesPath(conversationId))
                  }}
                  onQuote={async () => {
                    const conversationId = await conversationFor(work.id, work.conversationId)
                    if (conversationId) setQuotationTarget({ conversationId, title: card.title })
                  }}
                />
              )
            })}
          </div>
        )}

        {meta && meta.totalPages > 1 && (
          <Pagination className="mt-5" page={meta.page} totalPages={meta.totalPages} total={meta.total} onPageChange={setPage} tone="primary" />
        )}
      </SectionCard>

      {quotationTarget && (
        <QuotationFormModal
          open
          onClose={() => setQuotationTarget(null)}
          conversationId={quotationTarget.conversationId}
          defaultTitle={quotationTarget.title}
          onSent={() => {
            const conversationId = quotationTarget.conversationId
            setQuotationTarget(null)
            navigate(companyMessagesPath(conversationId))
          }}
        />
      )}
    </div>
  )
}
