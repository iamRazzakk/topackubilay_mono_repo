import { useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { usersApi } from '../api/usersApi'

export function useUser(id: string | undefined) {
  return useQuery({
    queryKey: queryKeys.users.detail(id ?? ''),
    queryFn: () => usersApi.get(id as string),
    enabled: Boolean(id),
  })
}
