import { Check, Pencil, Power, PowerOff, Users } from 'lucide-react'
import { useTranslation } from 'react-i18next'

import Avatar from '@/core/components/ui/Avatar'
import Badge from '@/core/components/ui/Badge'
import DropdownMenu from '@/core/components/ui/DropdownMenu'
import { cn } from '@/core/utils/cn'
import { formatCurrency } from '@/core/utils/format'

import type { SubscriptionPackage } from '../types'

export interface PackageCardProps {
  subscriptionPackage: SubscriptionPackage
  onEdit: (subscriptionPackage: SubscriptionPackage) => void
  onDeactivate: (subscriptionPackage: SubscriptionPackage) => void
  onActivate: (subscriptionPackage: SubscriptionPackage) => void
}

export default function PackageCard({ subscriptionPackage, onEdit, onDeactivate, onActivate }: PackageCardProps) {
  const { t } = useTranslation('subscriptions')
  const { name, price, currency, audience, interval, durationMonths, features, isActive, activeUsers, activeUserAvatars } =
    subscriptionPackage

  return (
    <article
      className={cn(
        'flex h-full flex-col rounded-2xl border border-slate-200 bg-white p-5 shadow-xs dark:border-slate-800 dark:bg-slate-900',
        !isActive && 'opacity-75',
      )}
    >
      <header className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <div className="flex flex-wrap items-center gap-2">
            <Badge tone="primary">{t(`audience.${audience}`)}</Badge>
            {!isActive && <Badge tone="neutral" variant="outline">{t('common:status.inactive')}</Badge>}
          </div>
          <h3 className="mt-2 truncate text-lg font-semibold text-slate-900 dark:text-white">{name}</h3>
        </div>
        <DropdownMenu
          label={t('card.actionsFor', { name })}
          items={[
            { label: t('common:actions.edit'), icon: <Pencil className="size-4" aria-hidden />, onSelect: () => onEdit(subscriptionPackage) },
            isActive
              ? {
                  label: t('card.deactivate'),
                  icon: <PowerOff className="size-4" aria-hidden />,
                  tone: 'danger',
                  onSelect: () => onDeactivate(subscriptionPackage),
                }
              : { label: t('card.activate'), icon: <Power className="size-4" aria-hidden />, onSelect: () => onActivate(subscriptionPackage) },
          ]}
        />
      </header>

      <p className="mt-3 flex items-baseline gap-1.5">
        <span className="text-3xl font-semibold tracking-tight text-slate-900 dark:text-white">
          {price > 0 ? formatCurrency(price, currency) : t('card.free')}
        </span>
        {price > 0 && <span className="text-sm text-slate-500 dark:text-slate-400">{interval === 'yearly' ? t('period.year') : t('period.month', { count: durationMonths })}</span>}
      </p>

      {features.length > 0 ? (
        <ul className="mt-4 flex-1 space-y-2">
          {features.map((feature, index) => (
            <li key={`${index}-${feature}`} className="flex items-start gap-2 text-sm text-slate-700 dark:text-slate-200">
              <Check className="mt-0.5 size-4 shrink-0 text-success" aria-hidden />
              <span>{feature}</span>
            </li>
          ))}
        </ul>
      ) : (
        <p className="mt-4 flex-1 text-sm text-slate-500 dark:text-slate-400">{t('card.noFeatures')}</p>
      )}

      <footer className="mt-5 flex items-center justify-between gap-3 border-t border-slate-100 pt-4 dark:border-slate-800">
        <span className="inline-flex items-center gap-1.5 text-sm text-slate-600 dark:text-slate-300">
          <Users className="size-4" aria-hidden />
          {t('card.activeSubscribers', { count: activeUsers })}
        </span>
        {activeUserAvatars.length > 0 && (
          <div className="flex -space-x-2">
            {activeUserAvatars.map((avatarUrl) => (
              <Avatar key={avatarUrl} src={avatarUrl} name={t('card.subscriber')} size="sm" className="ring-2 ring-white dark:ring-slate-900" />
            ))}
          </div>
        )}
      </footer>
    </article>
  )
}
