import { useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { companyWorkApi } from '../api/companyWorkApi'

export function useCompanyStats() {
  return useQuery({ queryKey: queryKeys.company.stats, queryFn: companyWorkApi.stats })
}
