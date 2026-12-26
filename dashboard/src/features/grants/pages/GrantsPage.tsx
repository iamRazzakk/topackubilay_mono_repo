import { Plus } from 'lucide-react'
import { useState } from 'react'
import { Trans, useTranslation } from 'react-i18next'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import ConfirmDialog from '@/core/components/ConfirmDialog'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Button from '@/core/components/ui/Button'
import { LoadingRegion } from '@/core/components/ui/Skeleton'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { cn } from '@/core/utils/cn'

import GrantCard from '../components/GrantCard'
import GrantCardSkeleton from '../components/GrantCardSkeleton'
import GrantFormModal from '../components/GrantFormModal'
import { GRANT_FILTERS, type GrantFilter } from '../constants'
import { useDeleteGrant } from '../hooks/useGrantMutations'
import { useGrants } from '../hooks/useGrants'
import type { Grant } from '../types'

export default function GrantsPage() {
  const { t } = useTranslation('grants')
  const [filter, setFilter] = useState<GrantFilter>('every')
  const grants = useGrants(filter === 'every' ? {} : { category: filter })
  const deleteGrant = useDeleteGrant()

  const [formState, setFormState] = useState<{ open: boolean; grant: Grant | null }>({ open: false, grant: null })
  const [grantToDelete, setGrantToDelete] = useState<Grant | null>(null)

  const filterOptions = GRANT_FILTERS.map((value) => ({
    value,
    label: value === 'every' ? t('common:status.all') : value === 'all' ? t('region.nationwide') : t(`region.${value}`),
  }))

  const openCreate = () => setFormState({ open: true, grant: null })
  const closeDelete = () => {
    setGrantToDelete(null)
    deleteGrant.reset()
  }

  return (
    <>
      <HeroBanner
        title={t('page.title')}
        subtitle={t('page.subtitle')}
        actions={
          <Button variant="secondary" onClick={openCreate}>
            <Plus className="size-4" aria-hidden /> {t('page.addGrant')}
          </Button>
        }
      />

      <SectionCard
        title={t('page.listTitle')}
        actions={<ToggleGroup label={t('page.filterLabel')} value={filter} options={filterOptions} onChange={setFilter} />}
      >
        {grants.isError ? (
          <Alert tone="danger">{getErrorMessage(grants.error)}</Alert>
        ) : grants.isLoading ? (
          <LoadingRegion label={t('page.loading')} className="grid gap-5 md:grid-cols-2 xl:grid-cols-3 desk:grid-cols-4">
            {Array.from({ length: 6 }, (_, index) => (
              <GrantCardSkeleton key={index} />
            ))}
          </LoadingRegion>
        ) : !grants.data?.length ? (
          <EmptyState
            title={t('page.emptyTitle')}
            description={filter === 'every' ? t('page.emptyDescription') : t('page.emptyRegion')}
            action={
              <Button onClick={openCreate}>
                <Plus className="size-4" aria-hidden /> {t('page.addGrant')}
              </Button>
            }
          />
        ) : (
          <div
            className={cn(
              'grid gap-5 transition-opacity md:grid-cols-2 xl:grid-cols-3 desk:grid-cols-4',
              grants.isPlaceholderData && 'opacity-60',
            )}
          >
            {grants.data.map((grant) => (
              <GrantCard key={grant.id} grant={grant} onEdit={(item) => setFormState({ open: true, grant: item })} onDelete={setGrantToDelete} />
            ))}
          </div>
        )}
      </SectionCard>

      <GrantFormModal open={formState.open} grant={formState.grant} onClose={() => setFormState((current) => ({ ...current, open: false }))} />

      <ConfirmDialog
        open={Boolean(grantToDelete)}
        onClose={closeDelete}
        onConfirm={() => grantToDelete && deleteGrant.mutate(grantToDelete.id, { onSuccess: closeDelete })}
        title={t('delete.title')}
        description={
          <>
            <Trans
              t={t}
              i18nKey="delete.description"
              values={{ title: grantToDelete?.title ?? '' }}
              components={{ strong: <strong /> }}
            />
            {deleteGrant.isError && (
              <Alert tone="danger" className="mt-3">
                {getErrorMessage(deleteGrant.error)}
              </Alert>
            )}
          </>
        }
        confirmLabel={t('common:actions.delete')}
        tone="danger"
        isLoading={deleteGrant.isPending}
      />
    </>
  )
}
