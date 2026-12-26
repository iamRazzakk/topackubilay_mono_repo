import { Package, Plus, Users } from 'lucide-react'
import { useState } from 'react'
import { Trans, useTranslation } from 'react-i18next'
import { useSearchParams } from 'react-router'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import ConfirmDialog from '@/core/components/ConfirmDialog'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Button from '@/core/components/ui/Button'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import Switch from '@/core/components/ui/Switch'
import { cn } from '@/core/utils/cn'

import PackageCard from '../components/PackageCard'
import PackageCardSkeleton from '../components/PackageCardSkeleton'
import PackageFormModal from '../components/PackageFormModal'
import SubscribersSection from '../components/SubscribersSection'
import { useDeactivatePackage, useUpdatePackage } from '../hooks/usePackageMutations'
import { usePackages } from '../hooks/usePackages'
import { useSubscriptionSettings, useUpdateSubscriptionSettings } from '../hooks/useSubscriptionSettings'
import type { SubscriptionPackage } from '../types'

type Tab = 'packages' | 'subscribers'

export default function SubscriptionsPage() {
  const { t } = useTranslation('subscriptions')
  const [searchParams, setSearchParams] = useSearchParams()
  const tab: Tab = searchParams.get('tab') === 'subscribers' ? 'subscribers' : 'packages'
  const changeTab = (next: Tab) =>
    setSearchParams(next === 'packages' ? {} : { tab: next }, { replace: true })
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
        title={t('page.title')}
        subtitle={t('page.subtitle')}
        actions={
          tab === 'packages' ? (
            <Button variant="secondary" onClick={openCreate}>
              <Plus className="size-4" aria-hidden /> {t('page.addPackage')}
            </Button>
          ) : undefined
        }
      />

      <div role="tablist" aria-label={t('page.title')} className="mb-6 flex gap-1 border-b border-slate-200 dark:border-slate-800">
        {(
          [
            { value: 'packages', label: t('tabs.packages'), icon: Package },
            { value: 'subscribers', label: t('tabs.subscribers'), icon: Users },
          ] as const
        ).map(({ value, label, icon: Icon }) => (
          <button
            key={value}
            type="button"
            role="tab"
            id={`subscriptions-tab-${value}`}
            aria-selected={tab === value}
            aria-controls={`subscriptions-panel-${value}`}
            onClick={() => changeTab(value)}
            className={cn(
              '-mb-px inline-flex items-center gap-2 border-b-2 px-4 py-2.5 text-sm font-semibold transition-colors',
              tab === value
                ? 'border-primary text-primary'
                : 'border-transparent text-slate-500 hover:text-slate-800 dark:text-slate-400 dark:hover:text-slate-200',
            )}
          >
            <Icon className="size-4" aria-hidden /> {label}
          </button>
        ))}
      </div>

      {tab === 'subscribers' ? (
        <div role="tabpanel" id="subscriptions-panel-subscribers" aria-labelledby="subscriptions-tab-subscribers">
          <SubscribersSection />
        </div>
      ) : (
      <div role="tabpanel" id="subscriptions-panel-packages" aria-labelledby="subscriptions-tab-packages" className="space-y-6">
        <SectionCard>
          {settings.isError ? (
            <Alert tone="danger">{getErrorMessage(settings.error)}</Alert>
          ) : (
            <div className="flex items-center justify-between gap-4">
              <div>
                <p className="font-semibold text-slate-900 dark:text-white">{t('sales.title')}</p>
                <p className="text-sm text-slate-500 dark:text-slate-400">
                  {t('sales.description')}
                </p>
              </div>
              {settings.isLoading ? (
                <LoadingRegion label={t('sales.loading')}>
                  <Skeleton className="h-6 w-11 rounded-full" />
                </LoadingRegion>
              ) : (
                <div className="flex items-center gap-3">
                  <span className="text-sm font-medium text-slate-600 dark:text-slate-300">{salesEnabled ? t('sales.on') : t('sales.off')}</span>
                  <Switch
                    checked={salesEnabled}
                    onChange={(checked) => updateSettings.mutate(checked)}
                    disabled={updateSettings.isPending}
                    label={t('sales.title')}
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

        <SectionCard title={t('packages.title')}>
          {packages.isError ? (
            <Alert tone="danger">{getErrorMessage(packages.error)}</Alert>
          ) : packages.isLoading ? (
            <LoadingRegion label={t('packages.loading')} className="grid gap-5 md:grid-cols-2 xl:grid-cols-3">
              {Array.from({ length: 3 }, (_, index) => (
                <PackageCardSkeleton key={index} />
              ))}
            </LoadingRegion>
          ) : !packages.data?.length ? (
            <EmptyState
              title={t('packages.emptyTitle')}
              description={t('packages.emptyDescription')}
              action={
                <Button onClick={openCreate}>
                  <Plus className="size-4" aria-hidden /> {t('page.addPackage')}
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
      )}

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
        title={t('deactivate.title')}
        description={
          <>
            <Trans
              t={t}
              i18nKey="deactivate.description"
              values={{ name: packageToDeactivate?.name ?? '' }}
              components={{ strong: <strong /> }}
            />
            {deactivatePackage.isError && (
              <Alert tone="danger" className="mt-3">
                {getErrorMessage(deactivatePackage.error)}
              </Alert>
            )}
          </>
        }
        confirmLabel={t('deactivate.confirm')}
        tone="danger"
        isLoading={deactivatePackage.isPending}
      />
    </>
  )
}
