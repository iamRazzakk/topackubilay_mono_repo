import { useMutation } from '@tanstack/react-query'

import { toast } from '@/core/store/toastStore'

import { authApi } from '../api/authApi'

export function useForgotPassword() {
  return useMutation({ mutationFn: (email: string) => authApi.forgotPassword(email) })
}

export function useResetPassword() {
  return useMutation({
    mutationFn: (body: { email: string; code: string; newPassword: string }) => authApi.resetPassword(body),
    onSuccess: () => toast.success('Password updated. Sign in with your new password.'),
  })
}
