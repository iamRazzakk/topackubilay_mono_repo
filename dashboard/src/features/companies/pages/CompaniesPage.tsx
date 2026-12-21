import { CheckCircle2, FileSearch, Pencil, Plus, PowerOff, Star, Trash2 } from 'lucide-react'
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
import DropdownMenu, { type DropdownItem } from '@/core/components/ui/DropdownMenu'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { formatDate } from '@/core/utils/format'

import CompanyFormModal from '../components/CompanyFormModal'
import CompanyStatusBadge, { CompanyVerificationBadge } from '../components/CompanyStatusBadge'
import CompanyVerificationModal from '../components/CompanyVerificationModal'
import { useCompanies } from '../hooks/useCompanies'
import { useDeleteCompany, useSetCompanyStatus } from '../hooks/useCompanyMutations'
import type { Company } from '../types'

type CompanyFilter = 'all' | 'to_verify'

const FILTER_OPTIONS: Array<{ value: CompanyFilter; label: string }> = [
  { value: 'all', label: 'All companies' },
  { value: 'to_verify', label: 'To verify' },
]

type PendingAction = { type: 'activate' | 'deactivate' | 'delete'; company: Company } | null

export default function CompaniesPage() {
  const [searchParams, setSearchParams] = useSearchParams()
  const filter: CompanyFilter = searchParams.get('filter') === 'to_verify' ? 'to_verify' : 'all'
  const { search, setSearch, setPage, params } = usePagination()
  const { data, isLoading, isFetching, error } = useCompanies({
    ...params,
    verificationStatus: filter === 'to_verify' ? 'pending' : undefined,
  })

  const [formState, setFormState] = useState<{ open: boolean; company: Company | null }>({ open: false, company: null })
  const [verifyingCompany, setVerifyingCompany] = useState<Company | null>(null)
  const [pendingAction, setPendingAction] = useState<PendingAction>(null)
  const setCompanyStatus = useSetCompanyStatus()
  const deleteCompany = useDeleteCompany()

  const changeFilter = (nextFilter: CompanyFilter) =>
    setSearchParams(
      (current) => {
        const next = new URLSearchParams(current)
        if (nextFilter === 'all') next.delete('filter')
        else next.set('filter', nextFilter)
        next.delete('page')
        return next
      },
      { replace: true },
    )

  const closeAction = () => setPendingAction(null)
  const confirmAction = () => {
    if (!pendingAction) return
    const { type, company } = pendingAction
    if (type === 'delete') deleteCompany.mutate(company.id, { onSuccess: closeAction })
    else setCompanyStatus.mutate({ id: company.id, status: type === 'activate' ? 'active' : 'inactive' }, { onSuccess: closeAction })
  }

  const menuItems = (company: Company): DropdownItem[] => [
    { label: 'Edit', icon: <Pencil className="size-4" aria-hidden />, onSelect: () => setFormState({ open: true, company }) },
    {
      label: company.verification.status === 'pending' ? 'Review verification' : 'View verification',
      icon: <FileSearch className="size-4" aria-hidden />,
      onSelect: () => setVerifyingCompany(company),
    },
    company.status === 'active'
      ? {
          label: 'Deactivate',
          icon: <PowerOff className="size-4" aria-hidden />,
          onSelect: () => setPendingAction({ type: 'deactivate', company }),
        }
      : {
          label: 'Activate',
          icon: <CheckCircle2 className="size-4" aria-hidden />,
          onSelect: () => setPendingAction({ type: 'activate', company }),
        },
    { label: 'Delete', tone: 'danger', icon: <Trash2 className="size-4" aria-hidden />, onSelect: () => setPendingAction({ type: 'delete', company }) },
  ]

  const columns: Column<Company>[] = [
    {
      key: 'name',
      header: 'Company',
      cell: (company) => (
        <div className="flex items-center gap-3">
          <Avatar name={company.name} src={company.logo} size="sm" />
          <div className="min-w-0">
            <p className="truncate font-medium text-slate-900 dark:text-white">{company.name}</p>
            <p className="truncate text-xs text-slate-500 dark:text-slate-400">{company.email}</p>
          </div>
        </div>
      ),
    },
    { key: 'phone', header: 'Phone', cell: (company) => company.phone || '—' },
    {
      key: 'rating',
      header: 'Rating',
      cell: (company) => (
        <span className="inline-flex items-center gap-1">
          <Star className="size-3.5 fill-amber-400 text-amber-400" aria-hidden />
          {company.rating.average.toFixed(1)}
          <span className="text-xs text-slate-500">({company.rating.count})</span>
        </span>
      ),
    },
    { key: 'created', header: 'Added', cell: (company) => formatDate(company.createdAt) },
    {
      key: 'verification',
      header: 'Verification',
      cell: (company) =>
        company.verification.status === 'pending' ? (
          <Button size="sm" variant="outline-primary" onClick={() => setVerifyingCompany(company)}>
            <FileSearch className="size-3.5" aria-hidden /> Review
          </Button>
        ) : (
          <CompanyVerificationBadge status={company.verification.status} />
        ),
    },
    { key: 'status', header: 'Status', cell: (company) => <CompanyStatusBadge status={company.status} /> },
    {
      key: 'actions',
      header: <span className="sr-only">Actions</span>,
      className: 'w-12 text-right',
      cell: (company) => <DropdownMenu label={`Actions for ${company.name}`} items={menuItems(company)} />,
    },
  ]

  const actionName = pendingAction?.company.name ?? 'company'

  return (
    <div>
      <HeroBanner
        title="Companies"
        subtitle="Add contractor companies, verify their documents and switch their access on or off."
        actions={
          <Button variant="secondary" onClick={() => setFormState({ open: true, company: null })}>
            <Plus className="size-4" aria-hidden /> Add company
          </Button>
        }
      />
      <SectionCard
        title={filter === 'to_verify' ? 'Waiting for verification' : 'All companies'}
        actions={<TableSearch value={search} onChange={setSearch} placeholder="Search name, email or phone" />}
      >
        <ToggleGroup label="Company filter" className="mb-4" value={filter} options={FILTER_OPTIONS} onChange={changeFilter} />
        {error && (
          <Alert tone="danger" className="mb-4">
            {getErrorMessage(error)}
          </Alert>
        )}
        <DataTable
          columns={columns}
          rows={data?.items}
          rowKey={(company) => company.id}
          isLoading={isLoading}
          isFetching={isFetching}
          meta={data?.meta}
          onPageChange={setPage}
          emptyTitle={filter === 'to_verify' ? 'No companies waiting for verification' : search ? 'No companies match your search' : 'No companies yet'}
        />
      </SectionCard>

      <CompanyFormModal open={formState.open} company={formState.company} onClose={() => setFormState({ open: false, company: null })} />
      <CompanyVerificationModal company={verifyingCompany} onClose={() => setVerifyingCompany(null)} />
      <ConfirmDialog
        open={Boolean(pendingAction)}
        onClose={closeAction}
        onConfirm={confirmAction}
        isLoading={setCompanyStatus.isPending || deleteCompany.isPending}
        tone={pendingAction?.type === 'activate' ? 'primary' : 'danger'}
        title={
          pendingAction?.type === 'delete'
            ? `Delete ${actionName}?`
            : pendingAction?.type === 'activate'
              ? `Activate ${actionName}?`
              : `Deactivate ${actionName}?`
        }
        confirmLabel={pendingAction?.type === 'delete' ? 'Delete' : pendingAction?.type === 'activate' ? 'Activate' : 'Deactivate'}
        description={
          pendingAction?.type === 'delete'
            ? 'The company disappears from every list and all its users are blocked and signed out.'
            : pendingAction?.type === 'activate'
              ? 'The company and its employees can sign in and receive work again.'
              : 'The company’s users are signed out and the company stops receiving work until you activate it.'
        }
      />
    </div>
  )
}
