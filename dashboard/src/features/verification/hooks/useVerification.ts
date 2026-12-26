import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { verificationApi } from '../api/verificationApi'

export function useVerification() {
  return useQuery({ queryKey: queryKeys.company.verification, queryFn: verificationApi.get })
}

export function useSubmitVerification() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: verificationApi.submit,
    onSuccess: (verification) => {
      queryClient.setQueryData(queryKeys.company.verification, verification)
      toast.success(i18n.t('verification:toast.submitted'))
    },
  })
}
