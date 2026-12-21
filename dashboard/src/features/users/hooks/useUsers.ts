import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { usersApi, type UserListParams } from '../api/usersApi'

export function useUsers(params: UserListParams) {
  return useQuery({
    queryKey: queryKeys.users.list(params),
    queryFn: () => usersApi.list(params),
    placeholderData: keepPreviousData,
  })
}
