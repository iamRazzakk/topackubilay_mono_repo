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
        title={action?.type === 'block' ? `Block ${action.user.name}?` : `Unblock ${action?.user.name ?? 'user'}?`}
        confirmLabel={action?.type === 'block' ? 'Block' : 'Unblock'}
        description={
          action?.type === 'block'
            ? 'They are signed out everywhere and cannot sign in until you unblock them.'
            : 'They can sign in and use the app again.'
        }
      />
      <ConfirmDialog
        open={action?.type === 'delete'}
        onClose={onClose}
        onConfirm={confirmDelete}
        isLoading={deleteUser.isPending}
        tone="danger"
        title={`Delete ${action?.user.name ?? 'user'}?`}
        confirmLabel="Delete"
        description="The account is removed from every list and signed out. This cannot be undone from the dashboard."
      />
    </>
  )
}
