import { useMutation } from '@tanstack/react-query'

import { queryClient } from '@/app/providers/queryClient'
import i18n from '@/core/i18n'
import { useAuthStore } from '@/core/store/authStore'

import { authApi } from '../api/authApi'

export class WrongRoleError extends Error {
  constructor() {
    super(i18n.t('auth:login.wrongRole'))
  }
}

/** Only admin and company_admin may sign in here. */
export function useLogin() {
  const setSession = useAuthStore((state) => state.setSession)
  return useMutation({
    mutationFn: async (values: { email: string; password: string }) => {
      const session = await authApi.login(values)
      if (session.user.role !== 'admin' && session.user.role !== 'company_admin') throw new WrongRoleError()
      return session
    },
    onSuccess: (session) => {
      queryClient.clear()
      setSession(session)
    },
  })
}
