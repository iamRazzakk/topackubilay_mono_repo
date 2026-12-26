import { ArrowLeft, Ban, CheckCircle2, Star, Trash2 } from 'lucide-react'
import { useState, type ReactNode } from 'react'
import { useTranslation } from 'react-i18next'
import { Link, useNavigate, useParams } from 'react-router'

import { ROUTES } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import Avatar from '@/core/components/ui/Avatar'
import Button from '@/core/components/ui/Button'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import { localeOf } from '@/core/i18n'
import { formatDate } from '@/core/utils/format'

import UserActionDialogs, { type UserAction } from '../components/UserActionDialogs'
import UserStatusBadge from '../components/UserStatusBadge'
import { USER_ROLE_LABEL_KEYS } from '../constants'
import { useUser } from '../hooks/useUser'

function DetailItem({ label, children }: { label: string; children: ReactNode }) {
  return (
    <div>
      <dt className="text-xs font-medium tracking-wide text-slate-500 uppercase dark:text-slate-400">{label}</dt>
      <dd className="mt-1 text-sm break-words text-slate-900 dark:text-slate-100">{children || '—'}</dd>
    </div>
  )
}

function UserDetailSkeleton() {
  const { t } = useTranslation('users')
  return (
    <LoadingRegion label={t('detail.loading')} className="space-y-6 rounded-2xl bg-white p-6 dark:bg-slate-900">
      <div className="flex items-center gap-4">
        <Skeleton className="size-16 rounded-full" />
        <div className="space-y-2">
          <Skeleton className="h-5 w-48" />
          <Skeleton className="h-4 w-64" />
        </div>
      </div>
      <div className="grid gap-4 sm:grid-cols-2">
        {Array.from({ length: 6 }, (_, index) => (
          <div key={index} className="space-y-2">
            <Skeleton className="h-3 w-24" />
            <Skeleton className="h-4 w-40" />
          </div>
        ))}
      </div>
    </LoadingRegion>
  )
}

export default function UserDetailPage() {
  const { t } = useTranslation('users')
  const { id } = useParams()
  const navigate = useNavigate()
  const { data: user, isLoading, error } = useUser(id)
  const [action, setAction] = useState<UserAction>(null)
  const roleLabel = user ? (USER_ROLE_LABEL_KEYS[user.role] ? t(USER_ROLE_LABEL_KEYS[user.role]) : user.role) : ''

  return (
    <div>
      <HeroBanner
        title={user?.name ?? t('detail.fallbackTitle')}
        subtitle={user ? t('detail.subtitle', { role: roleLabel, date: formatDate(user.createdAt) }) : t('detail.fallbackSubtitle')}
      />
      <Link
        to={ROUTES.USERS}
        className="mb-4 inline-flex items-center gap-1.5 text-sm font-medium text-slate-600 hover:text-primary dark:text-slate-300"
      >
        <ArrowLeft className="size-4" aria-hidden /> {t('detail.back')}
      </Link>
      <SectionCard
        title={t('detail.account')}
        actions={
          user && user.role !== 'admin' ? (
            <>
              {user.status === 'blocked' ? (
                <Button variant="outline" size="sm" onClick={() => setAction({ type: 'unblock', user })}>
                  <CheckCircle2 className="size-4" aria-hidden /> {t('actions.unblock')}
                </Button>
              ) : (
                <Button variant="outline-primary" size="sm" onClick={() => setAction({ type: 'block', user })}>
                  <Ban className="size-4" aria-hidden /> {t('actions.block')}
                </Button>
              )}
              <Button variant="danger" size="sm" onClick={() => setAction({ type: 'delete', user })}>
                <Trash2 className="size-4" aria-hidden /> {t('common:actions.delete')}
              </Button>
            </>
          ) : undefined
        }
      >
        {error ? (
          <Alert tone="danger">{getErrorMessage(error)}</Alert>
        ) : isLoading || !user ? (
          <UserDetailSkeleton />
        ) : (
          <div className="space-y-6 rounded-2xl border border-slate-200 bg-white p-6 dark:border-slate-800 dark:bg-slate-900">
            <div className="flex flex-wrap items-center gap-4">
              <Avatar name={user.name} src={user.avatar} size="lg" />
              <div className="min-w-0">
                <div className="flex flex-wrap items-center gap-2">
                  <h2 className="text-lg font-semibold text-slate-900 dark:text-white">{user.name}</h2>
                  <UserStatusBadge status={user.status} />
                </div>
                <p className="text-sm text-slate-500 dark:text-slate-400">{user.email}</p>
              </div>
            </div>
            <dl className="grid gap-x-6 gap-y-4 sm:grid-cols-2 lg:grid-cols-3">
              <DetailItem label={t('common:labels.role')}>{roleLabel}</DetailItem>
              <DetailItem label={t('common:labels.phone')}>{user.phone}</DetailItem>
              <DetailItem label={t('common:labels.address')}>{user.address}</DetailItem>
              <DetailItem label={t('detail.language')}>{user.language?.toUpperCase()}</DetailItem>
              <DetailItem label={t('table.joined')}>{formatDate(user.createdAt)}</DetailItem>
              <DetailItem label={t('detail.rating')}>
                <span className="inline-flex items-center gap-1">
                  <Star className="size-4 fill-amber-400 text-amber-400" aria-hidden />
                  {t('detail.ratingValue', { count: user.rating.count, average: new Intl.NumberFormat(localeOf(), { minimumFractionDigits: 1, maximumFractionDigits: 1 }).format(user.rating.average) })}
                </span>
              </DetailItem>
              {user.skill && <DetailItem label={t('detail.skill')}>{user.skill}</DetailItem>}
              {user.note && <DetailItem label={t('detail.note')}>{user.note}</DetailItem>}
              {user.bio && <DetailItem label={t('detail.bio')}>{user.bio}</DetailItem>}
            </dl>
          </div>
        )}
      </SectionCard>
      <UserActionDialogs action={action} onClose={() => setAction(null)} onDeleted={() => navigate(ROUTES.USERS, { replace: true })} />
    </div>
  )
}
