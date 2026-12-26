import { Ban, CheckCircle2, Eye, FileSearch, Star, Trash2 } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import ConfirmDialog from '@/core/components/ConfirmDialog'
import DataTable, { type Column } from '@/core/components/DataTable'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import TableSearch from '@/core/components/TableSearch'
import Avatar from '@/core/components/ui/Avatar'
import Button from '@/core/components/ui/Button'
import DropdownMenu from '@/core/components/ui/DropdownMenu'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { formatDate, formatDecimal } from '@/core/utils/format'

import TechnicianStatusBadge from '../components/TechnicianStatusBadge'
import TechnicianVerificationModal from '../components/TechnicianVerificationModal'
import { useDeleteTechnician, useSetTechnicianStatus } from '../hooks/useTechnicianMutations'
import { useTechnicianApplications, useTechnicians } from '../hooks/useTechnicians'
import type { Technician, TechnicianTab } from '../types'

const TABS: TechnicianTab[] = ['technicians', 'applications']

type PendingAction = { type: 'block' | 'unblock' | 'delete'; technician: Technician } | null

function NameCell({ technician }: { technician: Technician }) {
  return (
    <div className="flex items-center gap-3">
      <Avatar name={technician.name} src={technician.avatar} size="sm" />
      <div className="min-w-0">
        <p className="truncate font-medium text-slate-900 dark:text-white">{technician.name}</p>
        <p className="truncate text-xs text-slate-500 dark:text-slate-400">{technician.email}</p>
      </div>
    </div>
  )
}

export default function TechniciansPage() {
  const { t } = useTranslation('technicians')
  const [searchParams, setSearchParams] = useSearchParams()
  const tab: TechnicianTab = searchParams.get('tab') === 'applications' ? 'applications' : 'technicians'
  const { search, setSearch, setPage, params } = usePagination()

  const techniciansQuery = useTechnicians(params, tab === 'technicians')
  const applicationsQuery = useTechnicianApplications(params, tab === 'applications')
  const activeQuery = tab === 'applications' ? applicationsQuery : techniciansQuery

  const [selectedTechnician, setSelectedTechnician] = useState<Technician | null>(null)
  const [pendingAction, setPendingAction] = useState<PendingAction>(null)
  const setTechnicianStatus = useSetTechnicianStatus()
  const deleteTechnician = useDeleteTechnician()

  const changeTab = (nextTab: TechnicianTab) =>
    setSearchParams(nextTab === 'applications' ? { tab: 'applications' } : {}, { replace: true })

  const closeAction = () => setPendingAction(null)

  const confirmAction = () => {
    if (!pendingAction) return
    const { type, technician } = pendingAction
    if (type === 'delete') deleteTechnician.mutate(technician.id, { onSuccess: closeAction })
    else setTechnicianStatus.mutate({ id: technician.id, status: type === 'block' ? 'blocked' : 'active' }, { onSuccess: closeAction })
  }

  const technicianColumns: Column<Technician>[] = [
    { key: 'name', header: t('common:labels.name'), cell: (technician) => <NameCell technician={technician} /> },
    { key: 'phone', header: t('common:labels.phone'), cell: (technician) => technician.phone || '—' },
    {
      key: 'rating',
      header: t('table.rating'),
      cell: (technician) => (
        <span className="inline-flex items-center gap-1">
          <Star className="size-3.5 fill-amber-400 text-amber-400" aria-hidden />
          {formatDecimal(technician.rating.average)}
          <span className="text-xs text-slate-500">({technician.rating.count})</span>
        </span>
      ),
    },
    { key: 'jobs', header: t('table.jobsDone'), cell: (technician) => technician.completedJobs ?? 0 },
    { key: 'joined', header: t('table.joined'), cell: (technician) => formatDate(technician.createdAt) },
    { key: 'status', header: t('common:labels.status'), cell: (technician) => <TechnicianStatusBadge status={technician.status} /> },
    {
      key: 'actions',
      header: <span className="sr-only">{t('common:actions.actions')}</span>,
      className: 'w-12 text-right',
      cell: (technician) => (
        <DropdownMenu
          label={t('page.actionsFor', { name: technician.name })}
          items={[
            { label: t('common:actions.viewDetails'), icon: <Eye className="size-4" aria-hidden />, onSelect: () => setSelectedTechnician(technician) },
            technician.status === 'blocked'
              ? {
                  label: t('actions.unblock'),
                  icon: <CheckCircle2 className="size-4" aria-hidden />,
                  onSelect: () => setPendingAction({ type: 'unblock', technician }),
                }
              : {
                  label: t('actions.block'),
                  icon: <Ban className="size-4" aria-hidden />,
                  onSelect: () => setPendingAction({ type: 'block', technician }),
                },
            {
              label: t('common:actions.delete'),
              tone: 'danger',
              icon: <Trash2 className="size-4" aria-hidden />,
              onSelect: () => setPendingAction({ type: 'delete', technician }),
            },
          ]}
        />
      ),
    },
  ]

  const applicationColumns: Column<Technician>[] = [
    { key: 'name', header: t('table.applicant'), cell: (technician) => <NameCell technician={technician} /> },
    { key: 'phone', header: t('common:labels.phone'), cell: (technician) => technician.phone || '—' },
    { key: 'vat', header: t('table.vatNumber'), cell: (technician) => technician.vatNumber || '—' },
    { key: 'document', header: t('table.document'), cell: (technician) => (technician.cbeDocument ? t('table.uploaded') : t('table.missing')) },
    { key: 'submitted', header: t('table.submitted'), cell: (technician) => formatDate(technician.submittedAt ?? technician.createdAt) },
    {
      key: 'review',
      header: <span className="sr-only">{t('table.review')}</span>,
      className: 'text-right',
      cell: (technician) => (
        <Button size="sm" variant="outline-primary" onClick={() => setSelectedTechnician(technician)}>
          <FileSearch className="size-3.5" aria-hidden /> {t('actions.review')}
        </Button>
      ),
    },
  ]

  const isBlockAction = pendingAction?.type === 'block'
  const isDeleteAction = pendingAction?.type === 'delete'

  return (
    <div>
      <HeroBanner title={t('page.title')} subtitle={t('page.subtitle')} />
      <SectionCard
        title={tab === 'applications' ? t('page.applications') : t('page.allTechnicians')}
        actions={<TableSearch value={search} onChange={setSearch} placeholder={t('page.searchPlaceholder')} />}
      >
        <ToggleGroup
          label={t('page.tabsLabel')}
          className="mb-4"
          value={tab}
          options={TABS.map((value) => ({ value, label: t(`tabs.${value}`) }))}
          onChange={changeTab}
        />
        {activeQuery.error && (
          <Alert tone="danger" className="mb-4">
            {getErrorMessage(activeQuery.error)}
          </Alert>
        )}
        <DataTable
          key={tab}
          columns={tab === 'applications' ? applicationColumns : technicianColumns}
          rows={activeQuery.data?.items}
          rowKey={(technician) => technician.id}
          isLoading={activeQuery.isLoading}
          isFetching={activeQuery.isFetching}
          meta={activeQuery.data?.meta}
          onPageChange={setPage}
          emptyTitle={tab === 'applications' ? t('page.emptyApplications') : search ? t('page.emptySearch') : t('page.empty')}
        />
      </SectionCard>

      <TechnicianVerificationModal technician={selectedTechnician} onClose={() => setSelectedTechnician(null)} />

      <ConfirmDialog
        open={Boolean(pendingAction)}
        onClose={closeAction}
        onConfirm={confirmAction}
        isLoading={setTechnicianStatus.isPending || deleteTechnician.isPending}
        tone={isBlockAction || isDeleteAction ? 'danger' : 'primary'}
        title={
          isDeleteAction
            ? t('dialogs.deleteTitle', { name: pendingAction.technician.name })
            : isBlockAction
              ? t('dialogs.blockTitle', { name: pendingAction.technician.name })
              : t('dialogs.unblockTitle', { name: pendingAction?.technician.name ?? t('dialogs.fallbackName') })
        }
        confirmLabel={isDeleteAction ? t('common:actions.delete') : isBlockAction ? t('actions.block') : t('actions.unblock')}
        description={
          isDeleteAction
            ? t('dialogs.deleteDescription')
            : isBlockAction
              ? t('dialogs.blockDescription')
              : t('dialogs.unblockDescription')
        }
      />
    </div>
  )
}
