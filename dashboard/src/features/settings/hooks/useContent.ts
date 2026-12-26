import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { settingsApi } from '../api/settingsApi'
import type { ContentType } from '../types'

export function useContent(type: ContentType) {
  return useQuery({ queryKey: queryKeys.settings.content(type), queryFn: () => settingsApi.getContent(type) })
}

export function useSaveContent(type: ContentType) {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (content: string) => settingsApi.saveContent(type, content),
    onSuccess: (saved) => {
      queryClient.setQueryData(queryKeys.settings.content(type), saved)
      toast.success(i18n.t(`settings:toast.contentSaved.${type}`))
    },
  })
}
