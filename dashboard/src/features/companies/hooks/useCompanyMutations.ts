import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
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
      toast.success(i18n.t('companies:toast.created', { name: company.name, email: company.email }))
    },
  })
}

export function useUpdateCompany() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: ({ id, body }: { id: string; body: Partial<CompanyBody> }) => companiesApi.update(id, body),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(i18n.t('companies:toast.updated', { name: company.name }))
    },
  })
}

export function useSetCompanyStatus() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: ({ id, status }: { id: string; status: CompanyStatus }) => companiesApi.setStatus(id, status),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(
        i18n.t(company.status === 'inactive' ? 'companies:toast.deactivated' : 'companies:toast.activated', { name: company.name }),
      )
    },
  })
}

export function useDeleteCompany() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: (id: string) => companiesApi.remove(id),
    onSuccess: async () => {
      await invalidate()
      toast.success(i18n.t('companies:toast.deleted'))
    },
  })
}

export function useApproveCompanyVerification() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: (id: string) => companiesApi.approveVerification(id),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(i18n.t('companies:toast.verified', { name: company.name }))
    },
  })
}

export function useRejectCompanyVerification() {
  const invalidate = useInvalidateCompanies()
  return useMutation({
    mutationFn: ({ id, reason }: { id: string; reason: string }) => companiesApi.rejectVerification(id, reason),
    onSuccess: async (company) => {
      await invalidate()
      toast.success(i18n.t('companies:toast.verificationRejected', { name: company.name }))
    },
  })
}
