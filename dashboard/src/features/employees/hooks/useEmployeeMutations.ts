import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { employeesApi, type EmployeeBody } from '../api/employeesApi'

const EMPLOYEES_KEY = ['company', 'employees'] as const

function useInvalidateEmployees() {
  const queryClient = useQueryClient()
  return () => {
    void queryClient.invalidateQueries({ queryKey: EMPLOYEES_KEY })
    void queryClient.invalidateQueries({ queryKey: queryKeys.company.stats })
  }
}

export function useCreateEmployee() {
  const invalidate = useInvalidateEmployees()
  return useMutation({
    mutationFn: (body: EmployeeBody) => employeesApi.create(body),
    onSuccess: (employee) => {
      invalidate()
      toast.success(i18n.t('employees:toast.created', { name: employee.name, email: employee.email }))
    },
  })
}

export function useUpdateEmployee() {
  const invalidate = useInvalidateEmployees()
  return useMutation({
    mutationFn: ({ id, body }: { id: string; body: Partial<EmployeeBody> }) => employeesApi.update(id, body),
    onSuccess: () => {
      invalidate()
      toast.success(i18n.t('employees:toast.updated'))
    },
  })
}

export function useSetEmployeeStatus() {
  const invalidate = useInvalidateEmployees()
  return useMutation({
    mutationFn: ({ id, status }: { id: string; status: 'active' | 'blocked' }) => employeesApi.setStatus(id, status),
    onSuccess: (employee) => {
      invalidate()
      toast.success(
        i18n.t(employee.status === 'active' ? 'employees:toast.activated' : 'employees:toast.deactivated', { name: employee.name }),
      )
    },
  })
}

export function useDeleteEmployee() {
  const invalidate = useInvalidateEmployees()
  return useMutation({
    mutationFn: (id: string) => employeesApi.remove(id),
    onSuccess: () => {
      invalidate()
      toast.success(i18n.t('employees:toast.deleted'))
    },
  })
}
