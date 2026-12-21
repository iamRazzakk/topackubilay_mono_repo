import { Ban, CheckCircle2, Eye, FileSearch, Star, Trash2 } from 'lucide-react'
import { useState } from 'react'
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
import { formatDate } from '@/core/utils/format'

import TechnicianStatusBadge from '../components/TechnicianStatusBadge'
import TechnicianVerificationModal from '../components/TechnicianVerificationModal'
import { useDeleteTechnician, useSetTechnicianStatus } from '../hooks/useTechnicianMutations'
import { useTechnicianApplications, useTechnicians } from '../hooks/useTechnicians'
import type { Technician, TechnicianTab } from '../types'

const TAB_OPTIONS: Array<{ value: TechnicianTab; label: string }> = [
  { value: 'technicians', label: 'Technicians' },
  { value: 'applications', label: 'Applications' },
]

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
    { key: 'name', header: 'Name', cell: (technician) => <NameCell technician={technician} /> },
    { key: 'phone', header: 'Phone', cell: (technician) => technician.phone || '—' },
    {
      key: 'rating',
      header: 'Rating',
      cell: (technician) => (
        <span className="inline-flex items-center gap-1">
          <Star className="size-3.5 fill-amber-400 text-amber-400" aria-hidden />
          {technician.rating.average.toFixed(1)}
          <span className="text-xs text-slate-500">({technician.rating.count})</span>
        </span>
      ),
    },
    { key: 'jobs', header: 'Jobs done', cell: (technician) => technician.completedJobs ?? 0 },
    { key: 'joined', header: 'Joined', cell: (technician) => formatDate(technician.createdAt) },
    { key: 'status', header: 'Status', cell: (technician) => <TechnicianStatusBadge status={technician.status} /> },
    {
      key: 'actions',
      header: <span className="sr-only">Actions</span>,
      className: 'w-12 text-right',
      cell: (technician) => (
        <DropdownMenu
          label={`Actions for ${technician.name}`}
          items={[
            { label: 'View details', icon: <Eye className="size-4" aria-hidden />, onSelect: () => setSelectedTechnician(technician) },
            technician.status === 'blocked'
              ? {
                  label: 'Unblock',
                  icon: <CheckCircle2 className="size-4" aria-hidden />,
                  onSelect: () => setPendingAction({ type: 'unblock', technician }),
                }
              : {
                  label: 'Block',
                  icon: <Ban className="size-4" aria-hidden />,
                  onSelect: () => setPendingAction({ type: 'block', technician }),
                },
            {
              label: 'Delete',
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
    { key: 'name', header: 'Applicant', cell: (technician) => <NameCell technician={technician} /> },
    { key: 'phone', header: 'Phone', cell: (technician) => technician.phone || '—' },
    { key: 'vat', header: 'VAT number', cell: (technician) => technician.vatNumber || '—' },
    { key: 'document', header: 'Document', cell: (technician) => (technician.cbeDocument ? 'Uploaded' : 'Missing') },
    { key: 'submitted', header: 'Submitted', cell: (technician) => formatDate(technician.submittedAt ?? technician.createdAt) },
    {
      key: 'review',
      header: <span className="sr-only">Review</span>,
      className: 'text-right',
      cell: (technician) => (
        <Button size="sm" variant="outline-primary" onClick={() => setSelectedTechnician(technician)}>
          <FileSearch className="size-3.5" aria-hidden /> Review
        </Button>
      ),
    },
  ]

  const isBlockAction = pendingAction?.type === 'block'
  const isDeleteAction = pendingAction?.type === 'delete'

  return (
    <div>
      <HeroBanner title="Technicians" subtitle="Manage independent technicians and review new applications." />
      <SectionCard
        title={tab === 'applications' ? 'Applications' : 'All technicians'}
        actions={<TableSearch value={search} onChange={setSearch} placeholder="Search name, email or phone" />}
      >
        <ToggleGroup label="Technician lists" className="mb-4" value={tab} options={TAB_OPTIONS} onChange={changeTab} />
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
          emptyTitle={tab === 'applications' ? 'No applications waiting' : search ? 'No technicians match your search' : 'No technicians yet'}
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
            ? `Delete ${pendingAction.technician.name}?`
            : isBlockAction
              ? `Block ${pendingAction.technician.name}?`
              : `Unblock ${pendingAction?.technician.name ?? 'technician'}?`
        }
        confirmLabel={isDeleteAction ? 'Delete' : isBlockAction ? 'Block' : 'Unblock'}
        description={
          isDeleteAction
            ? 'The technician is removed from every list and signed out. This cannot be undone from the dashboard.'
            : isBlockAction
              ? 'They are signed out everywhere and stop receiving jobs until you unblock them.'
              : 'They can sign in and receive jobs again.'
        }
      />
    </div>
  )
}
