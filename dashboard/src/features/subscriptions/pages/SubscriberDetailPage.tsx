import { ArrowLeft, Briefcase, Building2, Check, Mail, MapPin, Phone, Star, Zap } from 'lucide-react'
import type { ReactNode } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useParams } from 'react-router'

import { ROUTES, userDetailPath } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Avatar from '@/core/components/ui/Avatar'
import Badge from '@/core/components/ui/Badge'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import { formatCurrency, formatDate, formatDecimal } from '@/core/utils/format'

import SubscriptionStatusBadge from '../components/SubscriptionStatusBadge'
import { useSubscriber } from '../hooks/useSubscriber'
import type { SubscriberDetail } from '../types'
import { subscriptionStatusGroup } from '../utils/subscriptionStatus'

const SUBSCRIBERS_TAB = `${ROUTES.SUBSCRIPTIONS}?tab=subscribers`

function InfoRow({ icon, children }: { icon: ReactNode; children: ReactNode }) {
  if (!children) return null
  return (
    <li className="flex items-start gap-2.5 text-sm text-slate-700 dark:text-slate-300">
      <span className="mt-0.5 text-slate-400">{icon}</span>
      <span className="min-w-0 break-words">{children}</span>
    </li>
  )
}

function Stat({ label, value }: { label: string; value: ReactNode }) {
  return (
    <div>
      <dt className="text-xs font-medium tracking-wide text-slate-500 uppercase dark:text-slate-400">{label}</dt>
      <dd className="mt-1 text-sm font-medium text-slate-900 dark:text-slate-100">{value}</dd>
    </div>
  )
}

function DetailSkeleton() {
  const { t } = useTranslation('subscriptions')
  return (
    <LoadingRegion label={t('detail.loading')} className="grid gap-6 lg:grid-cols-5">
      {[3, 2].map((span) => (
        <div key={span} className={span === 3 ? 'space-y-4 rounded-2xl bg-white p-6 lg:col-span-3 dark:bg-slate-900' : 'space-y-4 rounded-2xl bg-white p-6 lg:col-span-2 dark:bg-slate-900'}>
          <div className="flex items-center gap-4">
            <Skeleton className="size-16 rounded-full" />
            <div className="space-y-2">
              <Skeleton className="h-5 w-40" />
              <Skeleton className="h-4 w-56" />
            </div>
          </div>
          {Array.from({ length: 4 }, (_, index) => (
            <Skeleton key={index} className="h-4 w-full" />
          ))}
        </div>
      ))}
    </LoadingRegion>
  )
}

function SubscriberCard({ user }: { user: NonNullable<SubscriberDetail['user']> }) {
  const { t } = useTranslation('subscriptions')
  const offersServices = user.role === 'technician' || user.role === 'company_admin'
  return (
    <SectionCard title={t('detail.subscriber')} className="lg:col-span-3" bodyClassName="rounded-2xl border border-slate-200 bg-white p-6 dark:border-slate-800 dark:bg-slate-900">
      <div className="flex flex-wrap items-center gap-4">
        <Avatar name={user.name} src={user.avatar} size="lg" />
        <div className="min-w-0">
          <div className="flex flex-wrap items-center gap-2">
            <h2 className="text-lg font-semibold text-slate-900 dark:text-white">{user.name}</h2>
            <Badge tone="primary">{t(`common:roles.${user.role}`, { defaultValue: user.role })}</Badge>
            {user.deleted && <Badge tone="danger">{t('subscribers.deleted')}</Badge>}
          </div>
          <Link to={userDetailPath(user.id)} className="text-sm font-medium text-primary hover:underline">
            {t('detail.openProfile')}
          </Link>
        </div>
      </div>

      <ul className="mt-5 grid gap-2.5 sm:grid-cols-2">
        <InfoRow icon={<Mail className="size-4" aria-hidden />}>{user.email}</InfoRow>
        <InfoRow icon={<Phone className="size-4" aria-hidden />}>{user.phone}</InfoRow>
        <InfoRow icon={<MapPin className="size-4" aria-hidden />}>{user.address}</InfoRow>
        <InfoRow icon={<Building2 className="size-4" aria-hidden />}>{user.company?.name}</InfoRow>
      </ul>

      <dl className="mt-5 grid gap-4 border-t border-slate-100 pt-5 sm:grid-cols-3 dark:border-slate-800">
        <Stat label={t('detail.joined')} value={formatDate(user.joinedAt)} />
        {user.rating && (
          <Stat
            label={t('detail.rating')}
            value={
              <span className="inline-flex items-center gap-1">
                <Star className="size-4 fill-amber-400 text-amber-400" aria-hidden />
                {formatDecimal(user.rating.average)} ({user.rating.count})
              </span>
            }
          />
        )}
        {user.completedJobs !== undefined && <Stat label={t('detail.completedJobs')} value={user.completedJobs} />}
      </dl>

      {offersServices && (
        <div className="mt-6 space-y-4 border-t border-slate-100 pt-5 dark:border-slate-800">
          <div>
            <h3 className="mb-2 text-sm font-semibold text-slate-900 dark:text-white">{t('detail.categories')}</h3>
            {user.categories.length ? (
              <div className="flex flex-wrap gap-2">
                {user.categories.map((category) => (
                  <Badge key={category} tone="neutral" variant="outline">
                    {category}
                  </Badge>
                ))}
              </div>
            ) : (
              <p className="text-sm text-slate-500 dark:text-slate-400">{t('detail.noCategories')}</p>
            )}
          </div>
          {user.role === 'technician' && (
            <div>
              <h3 className="mb-2 text-sm font-semibold text-slate-900 dark:text-white">{t('detail.services')}</h3>
              {user.services.length ? (
                <ul className="divide-y divide-slate-100 rounded-xl border border-slate-200 dark:divide-slate-800 dark:border-slate-800">
                  {user.services.map((service, index) => (
                    <li key={`${service.name}-${index}`} className="flex items-center justify-between gap-3 px-4 py-3">
                      <div className="flex min-w-0 items-center gap-2.5">
                        {service.level === 'emergency' ? (
                          <Zap className="size-4 shrink-0 text-amber-500" aria-hidden />
                        ) : (
                          <Briefcase className="size-4 shrink-0 text-slate-400" aria-hidden />
                        )}
                        <div className="min-w-0">
                          <p className="truncate text-sm font-medium text-slate-900 dark:text-white">{service.name}</p>
                          <p className="text-xs text-slate-500 dark:text-slate-400">
                            {[service.category, t(`detail.level.${service.level}`)].filter(Boolean).join(' · ')}
                          </p>
                        </div>
                      </div>
                      <span className="shrink-0 text-sm font-semibold text-slate-900 dark:text-white">{formatCurrency(service.price)}</span>
                    </li>
                  ))}
                </ul>
              ) : (
                <p className="text-sm text-slate-500 dark:text-slate-400">{t('detail.noServices')}</p>
              )}
            </div>
          )}
        </div>
      )}
    </SectionCard>
  )
}

function PlanCard({ data }: { data: SubscriberDetail }) {
  const { t } = useTranslation('subscriptions')
  const pkg = data.package
  const active = subscriptionStatusGroup(data.status) === 'active'
  return (
    <div className="space-y-6 lg:col-span-2">
      <SectionCard title={t('detail.plan')} bodyClassName="rounded-2xl border border-slate-200 bg-white p-6 dark:border-slate-800 dark:bg-slate-900">
        {pkg ? (
          <>
            <div className="flex items-start justify-between gap-3">
              <div>
                <p className="text-lg font-semibold text-slate-900 dark:text-white">{pkg.name}</p>
                <p className="text-sm text-slate-500 dark:text-slate-400">{t(`audience.${pkg.audience}`)}</p>
              </div>
              <SubscriptionStatusBadge status={data.status} />
            </div>
            <p className="mt-4 text-3xl font-bold text-slate-900 dark:text-white">
              {formatCurrency(pkg.price, pkg.currency)}
              <span className="ml-1 text-sm font-medium text-slate-500 dark:text-slate-400">
                {pkg.interval === 'yearly' ? t('period.year') : t('period.month', { count: pkg.durationMonths })}
              </span>
            </p>
            {data.cancelAtPeriodEnd && active && (
              <Alert tone="warning" className="mt-4">
                {t('detail.cancelsOn', { date: formatDate(data.currentPeriodEnd) })}
              </Alert>
            )}
            <dl className="mt-5 grid grid-cols-2 gap-4 border-t border-slate-100 pt-5 dark:border-slate-800">
              <Stat label={t('subscribers.table.started')} value={formatDate(data.createdAt)} />
              <Stat label={t('subscribers.table.renews')} value={formatDate(data.currentPeriodEnd)} />
            </dl>
            {pkg.features.length > 0 && (
              <div className="mt-5 border-t border-slate-100 pt-5 dark:border-slate-800">
                <h3 className="mb-3 text-sm font-semibold text-slate-900 dark:text-white">{t('detail.included')}</h3>
                <ul className="space-y-2">
                  {pkg.features.map((feature) => (
                    <li key={feature} className="flex items-start gap-2 text-sm text-slate-700 dark:text-slate-300">
                      <Check className="mt-0.5 size-4 shrink-0 text-emerald-500" aria-hidden />
                      {feature}
                    </li>
                  ))}
                </ul>
              </div>
            )}
          </>
        ) : (
          <p className="text-sm text-slate-500 dark:text-slate-400">{t('detail.packageRemoved')}</p>
        )}
      </SectionCard>

      {data.history.length > 0 && (
        <SectionCard title={t('detail.history')} bodyClassName="rounded-2xl border border-slate-200 bg-white p-6 dark:border-slate-800 dark:bg-slate-900">
          <ul className="space-y-3">
            {data.history.map((item) => (
              <li key={item.id} className="flex items-center justify-between gap-3 text-sm">
                <span className="text-slate-600 dark:text-slate-300">
                  {formatDate(item.createdAt)} → {formatDate(item.currentPeriodEnd)}
                </span>
                <SubscriptionStatusBadge status={item.status} />
              </li>
            ))}
          </ul>
        </SectionCard>
      )}
    </div>
  )
}

export default function SubscriberDetailPage() {
  const { t } = useTranslation('subscriptions')
  const { id } = useParams()
  const { data, isLoading, error } = useSubscriber(id)

  return (
    <div>
      <HeroBanner
        title={data?.user?.name ?? t('detail.fallbackTitle')}
        subtitle={data?.package ? t('detail.subtitle', { plan: data.package.name }) : t('detail.fallbackSubtitle')}
      />
      <Link
        to={SUBSCRIBERS_TAB}
        className="mb-4 inline-flex items-center gap-1.5 text-sm font-medium text-slate-600 hover:text-primary dark:text-slate-300"
      >
        <ArrowLeft className="size-4" aria-hidden /> {t('detail.back')}
      </Link>
      {error ? (
        <Alert tone="danger">{getErrorMessage(error)}</Alert>
      ) : isLoading || !data ? (
        <DetailSkeleton />
      ) : (
        <div className="grid items-start gap-6 lg:grid-cols-5">
          {data.user ? (
            <SubscriberCard user={data.user} />
          ) : (
            <SectionCard className="lg:col-span-3">
              <EmptyState title={t('detail.userMissing')} />
            </SectionCard>
          )}
          <PlanCard data={data} />
        </div>
      )}
    </div>
  )
}
