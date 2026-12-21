import { useMutation } from '@tanstack/react-query'

import { queryClient } from '@/app/providers/queryClient'
import { useAuthStore } from '@/core/store/authStore'

import { authApi } from '../api/authApi'

export class WrongRoleError extends Error {
  constructor() {
    super('This account cannot use the dashboard. Use the Belwork mobile app instead.')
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
