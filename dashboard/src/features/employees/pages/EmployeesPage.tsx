import { CheckCircle2, Pencil, Plus, PowerOff, Trash2 } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'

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

/** `labelKey` is translated at render. */
const STATUS_FILTERS: Array<{ value: EmployeeStatusFilter; labelKey: string }> = [
  { value: 'all', labelKey: 'common:status.all' },
  { value: 'active', labelKey: 'common:status.active' },
  { value: 'blocked', labelKey: 'common:status.inactive' },
]

type PendingAction = { type: 'delete' | 'toggle'; employee: Employee } | null

export default function EmployeesPage() {
  const { t } = useTranslation('employees')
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
      header: t('table.employee'),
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
    { key: 'phone', header: t('common:labels.phone'), cell: (employee) => employee.phone || '—' },
    { key: 'skill', header: t('table.skill'), cell: (employee) => employee.skill || '—' },
    { key: 'added', header: t('table.added'), cell: (employee) => formatDate(employee.createdAt) },
    { key: 'status', header: t('common:labels.status'), cell: (employee) => <EmployeeStatusBadge status={employee.status} /> },
    {
      key: 'actions',
      header: <span className="sr-only">{t('common:actions.actions')}</span>,
      className: 'w-12 text-right',
      cell: (employee) => (
        <DropdownMenu
          label={t('table.actionsFor', { name: employee.name })}
          items={[
            { label: t('common:actions.edit'), icon: <Pencil className="size-4" aria-hidden />, onSelect: () => setFormTarget({ employee }) },
            employee.status === 'active'
              ? { label: t('menu.deactivate'), icon: <PowerOff className="size-4" aria-hidden />, onSelect: () => setPending({ type: 'toggle', employee }) }
              : { label: t('menu.activate'), icon: <CheckCircle2 className="size-4" aria-hidden />, onSelect: () => setPending({ type: 'toggle', employee }) },
            { label: t('common:actions.delete'), tone: 'danger', icon: <Trash2 className="size-4" aria-hidden />, onSelect: () => setPending({ type: 'delete', employee }) },
          ]}
        />
      ),
    },
  ]

  const isDeactivating = pending?.type === 'toggle' && pending.employee.status === 'active'

  return (
    <div>
      <HeroBanner
        title={t('page.title')}
        subtitle={t('page.subtitle')}
        actions={
          <Button variant="secondary" onClick={() => setFormTarget({ employee: null })}>
            <Plus className="size-4" aria-hidden /> {t('page.addEmployee')}
          </Button>
        }
      />
      <SectionCard title={t('page.teamTitle')} actions={<TableSearch value={search} onChange={setSearch} placeholder={t('page.searchPlaceholder')} />}>
        <ToggleGroup
          label={t('common:labels.status')}
          className="mb-4"
          value={statusFilter}
          options={STATUS_FILTERS.map((option) => ({ value: option.value, label: t(option.labelKey) }))}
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
          emptyTitle={search ? t('empty.noMatch') : t('empty.none')}
          emptyDescription={search ? undefined : t('empty.noneHint')}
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
        title={pending?.type === 'delete' ? t('confirm.deleteTitle') : isDeactivating ? t('confirm.deactivateTitle') : t('confirm.activateTitle')}
        confirmLabel={pending?.type === 'delete' ? t('common:actions.delete') : isDeactivating ? t('menu.deactivate') : t('menu.activate')}
        description={
          <div className="space-y-3">
            <p>
              {pending?.type === 'delete'
                ? t('confirm.deleteDescription', { name: pending.employee.name })
                : isDeactivating
                  ? t('confirm.deactivateDescription', { name: pending?.employee.name })
                  : t('confirm.activateDescription', { name: pending?.employee.name })}
            </p>
            {pendingMutation.isError && <Alert tone="danger">{getErrorMessage(pendingMutation.error)}</Alert>}
          </div>
        }
      />
    </div>
  )
}
