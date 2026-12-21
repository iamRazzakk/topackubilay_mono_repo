import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import { toast } from '@/core/store/toastStore'

import { companiesApi } from '../api/companiesApi'
import type { CompanyBody } from '../schemas/companySchemas'
import type { CompanyStatus } from '../types'

function useInvalidateCompanies() {
  const queryClient = useQueryClient()
  return () =>
    Promise.all([
      queryClient.invalidateQueries({ queryKey: queryKeys.companies.all }),
      queryClient.invalidateQueries({ queryKey: queryKeys.overview.all }),
    ])
}

export function useCreateCompany() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: (body: CompanyBody) => companiesApi.create(body),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(`${company.name} created. Login details were emailed to ${company.email}.`)
    },
  })
}

export function useUpdateCompany() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: ({ id, body }: { id: string; body: Partial<CompanyBody> }) => companiesApi.update(id, body),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(`${company.name} updated`)
    },
  })
}

export function useSetCompanyStatus() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: ({ id, status }: { id: string; status: CompanyStatus }) => companiesApi.setStatus(id, status),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(company.status === 'inactive' ? `${company.name} deactivated` : `${company.name} activated`)
    },
  })
}

export function useDeleteCompany() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: (id: string) => companiesApi.remove(id),
    onSuccess: async () => {
      await invalidate()
      toast.success('Company deleted')
    },
  })
}

export function useApproveCompanyVerification() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: (id: string) => companiesApi.approveVerification(id),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(`${company.name} is verified`)
    },
  })
}

export function useRejectCompanyVerification() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: ({ id, reason }: { id: string; reason: string }) => companiesApi.rejectVerification(id, reason),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(`${company.name}'s verification was rejected`)
    },
  })
}
