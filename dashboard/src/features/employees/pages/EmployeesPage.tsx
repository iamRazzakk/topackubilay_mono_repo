import { CheckCircle2, Pencil, Plus, PowerOff, Trash2 } from 'lucide-react'
import { useState } from 'react'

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

import EmployeeFormModal from '../components/EmployeeFormModal'
import EmployeeStatusBadge from '../components/EmployeeStatusBadge'
import { useDeleteEmployee, useSetEmployeeStatus } from '../hooks/useEmployeeMutations'
import { useEmployees } from '../hooks/useEmployees'
import type { Employee, EmployeeStatusFilter } from '../types'

const STATUS_FILTERS: Array<{ value: EmployeeStatusFilter; label: string }> = [
  { value: 'all', label: 'All' },
  { value: 'active', label: 'Active' },
  { value: 'blocked', label: 'Inactive' },
]

type PendingAction = { type: 'delete' | 'toggle'; employee: Employee } | null

export default function EmployeesPage() {
  const { search, setSearch, setPage, params } = usePagination()
  const [statusFilter, setStatusFilter] = useState<EmployeeStatusFilter>('all')
  const { data, isLoading, isFetching, error } = useEmployees({
    ...params,
    status: statusFilter === 'all' ? undefined : statusFilter,
  })
  const [formTarget, setFormTarget] = useState<{ employee: Employee | null } | null>(null)
  const [pending, setPending] = useState<PendingAction>(null)
  const setStatus = useSetEmployeeStatus()
  const deleteEmployee = useDeleteEmployee()

  const confirmPending = () => {
    if (!pending) return
    const done = { onSuccess: () => setPending(null) }
    if (pending.type === 'delete') deleteEmployee.mutate(pending.employee.id, done)
    else setStatus.mutate({ id: pending.employee.id, status: pending.employee.status === 'active' ? 'blocked' : 'active' }, done)
  }
  const pendingMutation = pending?.type === 'delete' ? deleteEmployee : setStatus

  const columns: Column<Employee>[] = [
    {
      key: 'name',
      header: 'Employee',
      cell: (employee) => (
        <div className="flex items-center gap-3">
          <Avatar name={employee.name} src={employee.avatar} size="sm" />
          <div className="min-w-0">
            <p className="truncate font-medium text-slate-900 dark:text-white">{employee.name}</p>
            <p className="truncate text-xs text-slate-500 dark:text-slate-400">{employee.email}</p>
          </div>
        </div>
      ),
    },
    { key: 'phone', header: 'Phone', cell: (employee) => employee.phone || '—' },
    { key: 'skill', header: 'Skill', cell: (employee) => employee.skill || '—' },
    { key: 'added', header: 'Added', cell: (employee) => formatDate(employee.createdAt) },
    { key: 'status', header: 'Status', cell: (employee) => <EmployeeStatusBadge status={employee.status} /> },
    {
      key: 'actions',
      header: <span className="sr-only">Actions</span>,
      className: 'w-12 text-right',
      cell: (employee) => (
        <DropdownMenu
          label={`Actions for ${employee.name}`}
          items={[
            { label: 'Edit', icon: <Pencil className="size-4" aria-hidden />, onSelect: () => setFormTarget({ employee }) },
            employee.status === 'active'
              ? { label: 'Deactivate', icon: <PowerOff className="size-4" aria-hidden />, onSelect: () => setPending({ type: 'toggle', employee }) }
              : { label: 'Activate', icon: <CheckCircle2 className="size-4" aria-hidden />, onSelect: () => setPending({ type: 'toggle', employee }) },
            { label: 'Delete', tone: 'danger', icon: <Trash2 className="size-4" aria-hidden />, onSelect: () => setPending({ type: 'delete', employee }) },
          ]}
        />
      ),
    },
  ]

  const isDeactivating = pending?.type === 'toggle' && pending.employee.status === 'active'

  return (
    <div>
      <HeroBanner
        title="Employees"
        subtitle="Add the technicians who work for your company. They sign in to the Belwork app with the details we email them."
        actions={
          <Button variant="secondary" onClick={() => setFormTarget({ employee: null })}>
            <Plus className="size-4" aria-hidden /> Add employee
          </Button>
        }
      />
      <SectionCard title="Your team" actions={<TableSearch value={search} onChange={setSearch} placeholder="Search name, email or phone" />}>
        <ToggleGroup
          label="Status"
          className="mb-4"
          value={statusFilter}
          options={STATUS_FILTERS}
          onChange={(value) => {
            setStatusFilter(value)
            setPage(1)
          }}
        />
        {error && (
          <Alert tone="danger" className="mb-4">
            {getErrorMessage(error)}
          </Alert>
        )}
        <DataTable
          columns={columns}
          rows={data?.items}
          rowKey={(employee) => employee.id}
          isLoading={isLoading}
          isFetching={isFetching}
          meta={data?.meta}
          onPageChange={setPage}
          emptyTitle={search ? 'No employees match your search' : 'No employees yet'}
          emptyDescription={search ? undefined : 'Add your first employee to assign jobs to them.'}
        />
      </SectionCard>

      <EmployeeFormModal open={Boolean(formTarget)} employee={formTarget?.employee} onClose={() => setFormTarget(null)} />

      <ConfirmDialog
        open={Boolean(pending)}
        onClose={() => {
          setPending(null)
          pendingMutation.reset()
        }}
        onConfirm={confirmPending}
        isLoading={pendingMutation.isPending}
        tone={pending?.type === 'toggle' && !isDeactivating ? 'primary' : 'danger'}
        title={pending?.type === 'delete' ? 'Delete employee?' : isDeactivating ? 'Deactivate employee?' : 'Activate employee?'}
        confirmLabel={pending?.type === 'delete' ? 'Delete' : isDeactivating ? 'Deactivate' : 'Activate'}
        description={
          <div className="space-y-3">
            <p>
              {pending?.type === 'delete'
                ? `${pending.employee.name} will lose access to the app. This cannot be undone.`
                : isDeactivating
                  ? `${pending?.employee.name} will be signed out and cannot sign in until you activate them again.`
                  : `${pending?.employee.name} will be able to sign in again.`}
            </p>
            {pendingMutation.isError && <Alert tone="danger">{getErrorMessage(pendingMutation.error)}</Alert>}
          </div>
        }
      />
    </div>
  )
}
