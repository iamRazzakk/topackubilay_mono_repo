import { useTranslation } from 'react-i18next'

import ConfirmDialog from '@/core/components/ConfirmDialog'

import type { AppUser } from '../api/usersApi'
import { useDeleteUser, useSetUserStatus } from '../hooks/useUserMutations'

export type UserAction = { type: 'block' | 'unblock' | 'delete'; user: AppUser } | null

export interface UserActionDialogsProps {
  action: UserAction
  onClose: () => void
  onDeleted?: () => void
}

/** Block / unblock / delete confirmations shared by the list and the detail page. */
export default function UserActionDialogs({ action, onClose, onDeleted }: UserActionDialogsProps) {
  const { t } = useTranslation('users')
  const setUserStatus = useSetUserStatus()
  const deleteUser = useDeleteUser()

  const confirmStatus = () => {
    if (!action || action.type === 'delete') return
    setUserStatus.mutate(
      { id: action.user.id, status: action.type === 'block' ? 'blocked' : 'active' },
      { onSuccess: onClose },
    )
  }

  const confirmDelete = () => {
    if (action?.type !== 'delete') return
    deleteUser.mutate(action.user.id, {
      onSuccess: () => {
        onClose()
        onDeleted?.()
      },
    })
  }

  return (
    <>
      <ConfirmDialog
        open={action?.type === 'block' || action?.type === 'unblock'}
        onClose={onClose}
        onConfirm={confirmStatus}
        isLoading={setUserStatus.isPending}
        tone={action?.type === 'block' ? 'danger' : 'primary'}
        title={
          action?.type === 'block'
            ? t('dialogs.blockTitle', { name: action.user.name })
            : t('dialogs.unblockTitle', { name: action?.user.name ?? t('dialogs.fallbackName') })
        }
        confirmLabel={action?.type === 'block' ? t('actions.block') : t('actions.unblock')}
        description={action?.type === 'block' ? t('dialogs.blockDescription') : t('dialogs.unblockDescription')}
      />
      <ConfirmDialog
        open={action?.type === 'delete'}
        onClose={onClose}
        onConfirm={confirmDelete}
        isLoading={deleteUser.isPending}
        tone="danger"
        title={t('dialogs.deleteTitle', { name: action?.user.name ?? t('dialogs.fallbackName') })}
        confirmLabel={t('common:actions.delete')}
        description={t('dialogs.deleteDescription')}
      />
    </>
  )
}
