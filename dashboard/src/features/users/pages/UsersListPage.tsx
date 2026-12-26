import { Ban, CheckCircle2, Eye, Trash2 } from 'lucide-react'
import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { useNavigate, useSearchParams } from 'react-router'

import { userDetailPath } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import DataTable, { type Column } from '@/core/components/DataTable'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import TableSearch from '@/core/components/TableSearch'
import Avatar from '@/core/components/ui/Avatar'
import DropdownMenu from '@/core/components/ui/DropdownMenu'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { usePagination } from '@/core/hooks/usePagination'
import { formatDate } from '@/core/utils/format'

import type { AppUser } from '../api/usersApi'
import UserActionDialogs, { type UserAction } from '../components/UserActionDialogs'
import UserStatusBadge from '../components/UserStatusBadge'
import { USER_ROLE_OPTIONS, type ListedUserRole } from '../constants'
import { useUsers } from '../hooks/useUsers'

function isListedRole(value: string | null): value is ListedUserRole {
  return USER_ROLE_OPTIONS.some((option) => option.value === value)
}

export default function UsersListPage() {
  const { t } = useTranslation('users')
  const navigate = useNavigate()
  const [searchParams, setSearchParams] = useSearchParams()
  const roleParam = searchParams.get('role')
  const role: ListedUserRole = isListedRole(roleParam) ? roleParam : 'customer'
  const { search, setSearch, setPage, params } = usePagination()
  const { data, isLoading, isFetching, error } = useUsers({ ...params, role })
  const [action, setAction] = useState<UserAction>(null)

  const changeRole = (nextRole: ListedUserRole) =>
    setSearchParams(
      (current) => {
        const next = new URLSearchParams(current)
        if (nextRole === 'customer') next.delete('role')
        else next.set('role', nextRole)
        next.delete('page')
        return next
      },
      { replace: true },
    )

  const columns: Column<AppUser>[] = [
    {
      key: 'name',
      header: t('common:labels.name'),
      cell: (user) => (
        <div className="flex items-center gap-3">
          <Avatar name={user.name} src={user.avatar} size="sm" />
          <div className="min-w-0">
            <p className="truncate font-medium text-slate-900 dark:text-white">{user.name}</p>
            <p className="truncate text-xs text-slate-500 dark:text-slate-400">{user.email}</p>
          </div>
        </div>
      ),
    },
    { key: 'phone', header: t('common:labels.phone'), cell: (user) => user.phone || '—' },
    { key: 'joined', header: t('table.joined'), cell: (user) => formatDate(user.createdAt) },
    { key: 'status', header: t('common:labels.status'), cell: (user) => <UserStatusBadge status={user.status} /> },
    {
      key: 'actions',
      header: <span className="sr-only">{t('common:actions.actions')}</span>,
      className: 'w-12 text-right',
      cell: (user) => (
        <div onClick={(event) => event.stopPropagation()}>
          <DropdownMenu
            label={t('page.actionsFor', { name: user.name })}
            items={[
              { label: t('common:actions.viewDetails'), icon: <Eye className="size-4" aria-hidden />, onSelect: () => navigate(userDetailPath(user.id)) },
              user.status === 'blocked'
                ? { label: t('actions.unblock'), icon: <CheckCircle2 className="size-4" aria-hidden />, onSelect: () => setAction({ type: 'unblock', user }) }
                : { label: t('actions.block'), icon: <Ban className="size-4" aria-hidden />, onSelect: () => setAction({ type: 'block', user }) },
              { label: t('common:actions.delete'), tone: 'danger', icon: <Trash2 className="size-4" aria-hidden />, onSelect: () => setAction({ type: 'delete', user }) },
            ]}
          />
        </div>
      ),
    },
  ]

  return (
    <div>
      <HeroBanner title={t('page.title')} subtitle={t('page.subtitle')} />
      <SectionCard
        title={t('page.allUsers')}
        actions={<TableSearch value={search} onChange={setSearch} placeholder={t('page.searchPlaceholder')} />}
      >
        <ToggleGroup
          label={t('page.roleFilter')}
          className="mb-4"
          value={role}
          options={USER_ROLE_OPTIONS.map((option) => ({ value: option.value, label: t(option.labelKey) }))}
          onChange={changeRole}
        />
        {error && <Alert tone="danger" className="mb-4">{getErrorMessage(error)}</Alert>}
        <DataTable
          columns={columns}
          rows={data?.items}
          rowKey={(user) => user.id}
          isLoading={isLoading}
          isFetching={isFetching}
          meta={data?.meta}
          onPageChange={setPage}
          onRowClick={(user) => navigate(userDetailPath(user.id))}
          emptyTitle={search ? t('page.emptySearch') : t('page.empty')}
        />
      </SectionCard>
      <UserActionDialogs action={action} onClose={() => setAction(null)} />
    </div>
  )
}
