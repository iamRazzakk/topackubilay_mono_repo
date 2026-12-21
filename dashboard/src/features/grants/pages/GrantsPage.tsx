import { Plus } from 'lucide-react'
import { useState } from 'react'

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
import { GRANT_FILTER_OPTIONS, type GrantFilter } from '../constants'
import { useDeleteGrant } from '../hooks/useGrantMutations'
import { useGrants } from '../hooks/useGrants'
import type { Grant } from '../types'

export default function GrantsPage() {
  const [filter, setFilter] = useState<GrantFilter>('every')
  const grants = useGrants(filter === 'every' ? {} : { category: filter })
  const deleteGrant = useDeleteGrant()

  const [formState, setFormState] = useState<{ open: boolean; grant: Grant | null }>({ open: false, grant: null })
  const [grantToDelete, setGrantToDelete] = useState<Grant | null>(null)

  const openCreate = () => setFormState({ open: true, grant: null })
  const closeDelete = () => {
    setGrantToDelete(null)
    deleteGrant.reset()
  }

  return (
    <>
      <HeroBanner
        title="Grants"
        subtitle="Subsidies customers can apply for, by region."
        actions={
          <Button variant="secondary" onClick={openCreate}>
            <Plus className="size-4" aria-hidden /> Add grant
          </Button>
        }
      />

      <SectionCard
        title="All grants"
        actions={<ToggleGroup label="Filter by region" value={filter} options={GRANT_FILTER_OPTIONS} onChange={setFilter} />}
      >
        {grants.isError ? (
          <Alert tone="danger">{getErrorMessage(grants.error)}</Alert>
        ) : grants.isLoading ? (
          <LoadingRegion label="Loading grants" className="grid gap-5 md:grid-cols-2 xl:grid-cols-3 desk:grid-cols-4">
            {Array.from({ length: 6 }, (_, index) => (
              <GrantCardSkeleton key={index} />
            ))}
          </LoadingRegion>
        ) : !grants.data?.length ? (
          <EmptyState
            title="No grants yet"
            description={filter === 'every' ? 'Add a grant so customers can find subsidies.' : 'No grants for this region.'}
            action={
              <Button onClick={openCreate}>
                <Plus className="size-4" aria-hidden /> Add grant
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
        title="Delete grant?"
        description={
          <>
            <strong>{grantToDelete?.title}</strong> will be removed from the app. This cannot be undone.
            {deleteGrant.isError && (
              <Alert tone="danger" className="mt-3">
                {getErrorMessage(deleteGrant.error)}
              </Alert>
            )}
          </>
        }
        confirmLabel="Delete"
        tone="danger"
        isLoading={deleteGrant.isPending}
      />
    </>
  )
}
