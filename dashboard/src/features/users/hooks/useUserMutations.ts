import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { usersApi, type ChangeableUserStatus } from '../api/usersApi'

function useInvalidateUsers() {
  const queryClient = useQueryClient()
  return () =>
    Promise.all([
      queryClient.invalidateQueries({ queryKey: queryKeys.users.all }),
      queryClient.invalidateQueries({ queryKey: queryKeys.technicians.all }),
      queryClient.invalidateQueries({ queryKey: queryKeys.overview.all }),
    ])
}

export function useSetUserStatus() {
  const invalidate = useInvalidateUsers()
  return useMutation({
    mutationFn: ({ id, status }: { id: string; status: ChangeableUserStatus }) => usersApi.setStatus(id, status),
    onSuccess: async (user) => {
      await invalidate()
      toast.success(i18n.t(user.status === 'blocked' ? 'users:toast.blocked' : 'users:toast.active', { name: user.name }))
    },
  })
}

export function useDeleteUser() {
  const invalidate = useInvalidateUsers()
  return useMutation({
    mutationFn: (id: string) => usersApi.remove(id),
    onSuccess: async () => {
      await invalidate()
      toast.success(i18n.t('users:toast.deleted'))
    },
  })
}
