import { Pencil, Plus, Trash2 } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import ConfirmDialog from '@/core/components/ConfirmDialog'
import DataTable, { type Column } from '@/core/components/DataTable'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Badge from '@/core/components/ui/Badge'
import Button from '@/core/components/ui/Button'
import DropdownMenu from '@/core/components/ui/DropdownMenu'
import Switch from '@/core/components/ui/Switch'
import { formatCurrency } from '@/core/utils/format'

import ServiceCategoryFormModal from '../components/ServiceCategoryFormModal'
import { useDeleteServiceCategory, useServiceCategories, useUpdateServiceCategory } from '../hooks/useServiceCategories'
import type { ServiceCategory } from '../types'

export default function SettingsPage() {
  const { t } = useTranslation('settings')
  const { data, isLoading, isFetching, error } = useServiceCategories()
  const updateCategory = useUpdateServiceCategory()
  const deleteCategory = useDeleteServiceCategory()
  const [formTarget, setFormTarget] = useState<{ category: ServiceCategory | null } | null>(null)
  const [deleting, setDeleting] = useState<ServiceCategory | null>(null)

  const columns: Column<ServiceCategory>[] = [
    {
      key: 'name',
      header: t('categories.table.category'),
      cell: (category) => (
        <div className="flex items-center gap-3">
          {category.icon ? (
            <img src={category.icon} alt="" className="size-8 rounded-lg object-cover" />
          ) : (
            <span className="grid size-8 place-items-center rounded-lg bg-primary-soft text-xs font-semibold text-primary dark:bg-primary/20">
              {category.name.slice(0, 1).toUpperCase()}
            </span>
          )}
          <span className="font-medium text-slate-900 dark:text-white">{category.name}</span>
        </div>
      ),
    },
    {
      key: 'rate',
      header: t('categories.table.startingRate'),
      cell: (category) => (category.startingRate == null ? '—' : t('categories.table.fromRate', { amount: formatCurrency(category.startingRate) })),
    },
    { key: 'order', header: t('categories.table.order'), cell: (category) => category.sortOrder },
    {
      key: 'active',
      header: t('categories.table.visibleInApp'),
      cell: (category) => (
        <div className="flex items-center gap-3">
          <Switch
            checked={category.isActive}
            label={t('categories.table.showInApp', { name: category.name })}
            disabled={updateCategory.isPending && updateCategory.variables?.id === category.id}
            onChange={(isActive) => updateCategory.mutate({ id: category.id, body: { isActive } })}
          />
          {!category.isActive && <Badge>{t('categories.table.hidden')}</Badge>}
        </div>
      ),
    },
    {
      key: 'actions',
      header: <span className="sr-only">{t('common:actions.actions')}</span>,
      className: 'w-12 text-right',
      cell: (category) => (
        <DropdownMenu
          label={t('categories.table.actionsFor', { name: category.name })}
          items={[
            { label: t('common:actions.edit'), icon: <Pencil className="size-4" aria-hidden />, onSelect: () => setFormTarget({ category }) },
            { label: t('common:actions.delete'), tone: 'danger', icon: <Trash2 className="size-4" aria-hidden />, onSelect: () => setDeleting(category) },
          ]}
        />
      ),
    },
  ]

  return (
    <div>
      <HeroBanner
        title={t('categories.title')}
        subtitle={t('categories.subtitle')}
        actions={
          <Button variant="secondary" onClick={() => setFormTarget({ category: null })}>
            <Plus className="size-4" aria-hidden /> {t('categories.add')}
          </Button>
        }
      />
      <SectionCard title={t('categories.sectionTitle')}>
        {(error || updateCategory.isError) && (
          <Alert tone="danger" className="mb-4">
            {getErrorMessage(error ?? updateCategory.error)}
          </Alert>
        )}
        <DataTable
          columns={columns}
          rows={data}
          rowKey={(category) => category.id}
          isLoading={isLoading}
          isFetching={isFetching}
          emptyTitle={t('categories.emptyTitle')}
          emptyDescription={t('categories.emptyDescription')}
        />
      </SectionCard>

      <ServiceCategoryFormModal open={Boolean(formTarget)} category={formTarget?.category} onClose={() => setFormTarget(null)} />

      <ConfirmDialog
        open={Boolean(deleting)}
        onClose={() => {
          setDeleting(null)
          deleteCategory.reset()
        }}
        onConfirm={() => deleting && deleteCategory.mutate(deleting.id, { onSuccess: () => setDeleting(null) })}
        isLoading={deleteCategory.isPending}
        tone="danger"
        title={t('categories.delete.title')}
        confirmLabel={t('common:actions.delete')}
        description={
          <div className="space-y-3">
            <p>{t('categories.delete.description', { name: deleting?.name ?? '' })}</p>
            {deleteCategory.isError && <Alert tone="danger">{getErrorMessage(deleteCategory.error)}</Alert>}
          </div>
        }
      />
    </div>
  )
}
