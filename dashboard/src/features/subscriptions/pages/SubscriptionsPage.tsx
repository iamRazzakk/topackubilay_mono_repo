import { Plus } from 'lucide-react'
import { useState } from 'react'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import ConfirmDialog from '@/core/components/ConfirmDialog'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Button from '@/core/components/ui/Button'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import Switch from '@/core/components/ui/Switch'

import PackageCard from '../components/PackageCard'
import PackageCardSkeleton from '../components/PackageCardSkeleton'
import PackageFormModal from '../components/PackageFormModal'
import { useDeactivatePackage, useUpdatePackage } from '../hooks/usePackageMutations'
import { usePackages } from '../hooks/usePackages'
import { useSubscriptionSettings, useUpdateSubscriptionSettings } from '../hooks/useSubscriptionSettings'
import type { SubscriptionPackage } from '../types'

export default function SubscriptionsPage() {
  const packages = usePackages()
  const settings = useSubscriptionSettings()
  const updateSettings = useUpdateSubscriptionSettings()
  const updatePackage = useUpdatePackage()
  const deactivatePackage = useDeactivatePackage()

  const [formState, setFormState] = useState<{ open: boolean; subscriptionPackage: SubscriptionPackage | null }>({
    open: false,
    subscriptionPackage: null,
  })
  const [packageToDeactivate, setPackageToDeactivate] = useState<SubscriptionPackage | null>(null)

  const openCreate = () => setFormState({ open: true, subscriptionPackage: null })
  const openEdit = (subscriptionPackage: SubscriptionPackage) => setFormState({ open: true, subscriptionPackage })

  const salesEnabled = settings.data?.enabled ?? false

  return (
    <>
      <HeroBanner
        title="Subscriptions"
        subtitle="Manage the packages customers, technicians and companies can buy."
        actions={
          <Button variant="secondary" onClick={openCreate}>
            <Plus className="size-4" aria-hidden /> Add package
          </Button>
        }
      />

      <div className="space-y-6">
        <SectionCard>
          {settings.isError ? (
            <Alert tone="danger">{getErrorMessage(settings.error)}</Alert>
          ) : (
            <div className="flex items-center justify-between gap-4">
              <div>
                <p className="font-semibold text-slate-900 dark:text-white">Subscription sales</p>
                <p className="text-sm text-slate-500 dark:text-slate-400">
                  When off, nobody can buy a package and the free-plan limits are lifted for everyone.
                </p>
              </div>
              {settings.isLoading ? (
                <LoadingRegion label="Loading settings">
                  <Skeleton className="h-6 w-11 rounded-full" />
                </LoadingRegion>
              ) : (
                <div className="flex items-center gap-3">
                  <span className="text-sm font-medium text-slate-600 dark:text-slate-300">{salesEnabled ? 'On' : 'Off'}</span>
                  <Switch
                    checked={salesEnabled}
                    onChange={(checked) => updateSettings.mutate(checked)}
                    disabled={updateSettings.isPending}
                    label="Subscription sales"
                  />
                </div>
              )}
            </div>
          )}
          {updateSettings.isError && (
            <Alert tone="danger" className="mt-3">
              {getErrorMessage(updateSettings.error)}
            </Alert>
          )}
        </SectionCard>

        <SectionCard title="Packages">
          {packages.isError ? (
            <Alert tone="danger">{getErrorMessage(packages.error)}</Alert>
          ) : packages.isLoading ? (
            <LoadingRegion label="Loading packages" className="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
              {Array.from({ length: 3 }, (_, index) => (
                <PackageCardSkeleton key={index} />
              ))}
            </LoadingRegion>
          ) : !packages.data?.length ? (
            <EmptyState
              title="No packages yet"
              description="Add a package so users can subscribe."
              action={
                <Button onClick={openCreate}>
                  <Plus className="size-4" aria-hidden /> Add package
                </Button>
              }
            />
          ) : (
            <div className="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
              {packages.data.map((subscriptionPackage) => (
                <PackageCard
                  key={subscriptionPackage.id}
                  subscriptionPackage={subscriptionPackage}
                  onEdit={openEdit}
                  onDeactivate={setPackageToDeactivate}
                  onActivate={(item) => updatePackage.mutate({ id: item.id, body: { isActive: true } })}
                />
              ))}
            </div>
          )}
          {updatePackage.isError && !formState.open && (
            <Alert tone="danger" className="mt-4">
              {getErrorMessage(updatePackage.error)}
            </Alert>
          )}
        </SectionCard>
      </div>

      <PackageFormModal
        open={formState.open}
        subscriptionPackage={formState.subscriptionPackage}
        onClose={() => setFormState((current) => ({ ...current, open: false }))}
      />

      <ConfirmDialog
        open={Boolean(packageToDeactivate)}
        onClose={() => {
          setPackageToDeactivate(null)
          deactivatePackage.reset()
        }}
        onConfirm={() =>
          packageToDeactivate &&
          deactivatePackage.mutate(packageToDeactivate.id, { onSuccess: () => setPackageToDeactivate(null) })
        }
        title="Deactivate package?"
        description={
          <>
            <strong>{packageToDeactivate?.name}</strong> will be hidden from the app. Current subscribers keep it until their period ends.
            {deactivatePackage.isError && (
              <Alert tone="danger" className="mt-3">
                {getErrorMessage(deactivatePackage.error)}
              </Alert>
            )}
          </>
        }
        confirmLabel="Deactivate"
        tone="danger"
        isLoading={deactivatePackage.isPending}
      />
    </>
  )
}
