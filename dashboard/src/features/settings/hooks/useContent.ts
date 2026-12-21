import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import { toast } from '@/core/store/toastStore'

import { settingsApi } from '../api/settingsApi'
import { CONTENT_TABS, type ContentType } from '../types'

export function useContent(type: ContentType) {
  return useQuery({ queryKey: queryKeys.settings.content(type), queryFn: () => settingsApi.getContent(type) })
}

export function useSaveContent(type: ContentType) {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: (content: string) => settingsApi.saveContent(type, content),
    onSuccess: (saved) => {
      queryClient.setQueryData(queryKeys.settings.content(type), saved)
      const label = CONTENT_TABS.find((tab) => tab.value === type)?.label ?? 'Content'
      toast.success(`${label} saved`)
    },
  })
}
