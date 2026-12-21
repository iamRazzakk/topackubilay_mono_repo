import { keepPreviousData, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { companiesApi, type CompanyListParams } from '../api/companiesApi'

export function useCompanies(params: CompanyListParams) {
  return useQuery({
    queryKey: queryKeys.companies.list(params),
    queryFn: () => companiesApi.list(params),
    placeholderData: keepPreviousData,
  })
}
