import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { useAuthStore } from '@/core/store/authStore'
import { toast } from '@/core/store/toastStore'

import { profileApi, type PasswordBody, type ProfileBody } from '../api/profileApi'

export function useProfile() {
  const setUser = useAuthStore((state) => state.setUser)
  return useQuery({
    queryKey: queryKeys.profile.all,
    queryFn: async () => {
      const user = await profileApi.get()
      setUser(user)
      return user
    },
  })
}

export function useUpdateProfile() {
  const queryClient = useQueryClient()
  const setUser = useAuthStore((state) => state.setUser)
  return useMutation({
    mutationFn: (body: ProfileBody) => profileApi.update(body),
    onSuccess: (user) => {
      setUser(user)
      queryClient.setQueryData(queryKeys.profile.all, user)
      toast.success(i18n.t('profile:toast.profileUpdated'))
    },
  })
}

export function useChangePassword() {
  const queryClient = useQueryClient()
  const setSession = useAuthStore((state) => state.setSession)
  return useMutation({
    mutationFn: (body: PasswordBody) => profileApi.changePassword(body),
    onSuccess: (session) => {
      // Other devices are signed out; this one continues with the new session.
      setSession(session)
      queryClient.setQueryData(queryKeys.profile.all, session.user)
      toast.success(i18n.t('profile:toast.passwordChanged'))
    },
  })
}
