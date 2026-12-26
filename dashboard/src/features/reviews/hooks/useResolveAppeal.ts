import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { reviewsApi } from '../api/reviewsApi'
import type { AppealDecision } from '../types'

export function useResolveAppeal() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: ({ id, decision }: { id: string; decision: AppealDecision }) => reviewsApi.resolveAppeal(id, decision),
    onSuccess: async (appeal) => {
      await Promise.all([
        queryClient.invalidateQueries({ queryKey: queryKeys.reviews.all }),
        queryClient.invalidateQueries({ queryKey: queryKeys.technicians.all }),
        queryClient.invalidateQueries({ queryKey: queryKeys.companies.all }),
        queryClient.invalidateQueries({ queryKey: queryKeys.users.all }),
      ])
      toast.success(
        appeal.status === 'review_removed'
          ? i18n.t('reviews:toast.reviewRemoved', { code: appeal.code })
          : i18n.t('reviews:toast.appealDismissed', { code: appeal.code }),
      )
    },
  })
}
