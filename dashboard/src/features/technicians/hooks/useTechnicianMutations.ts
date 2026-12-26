import { useMutation, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import i18n from '@/core/i18n'
import { toast } from '@/core/store/toastStore'

import { techniciansApi } from '../api/techniciansApi'

function useInvalidateTechnicians() {
  const queryClient = useQueryClient()
  return () =>
    Promise.all([
      queryClient.invalidateQueries({ queryKey: queryKeys.technicians.all }),
      queryClient.invalidateQueries({ queryKey: queryKeys.users.all }),
      queryClient.invalidateQueries({ queryKey: queryKeys.overview.all }),
    ])
}

export function useApproveTechnician() {
  const invalidate = useInvalidateTechnicians()
  return useMutation({
    mutationFn: (id: string) => techniciansApi.approve(id),
    onSuccess: async (technician) => {
      await invalidate()
      toast.success(i18n.t('technicians:toast.approved', { name: technician.name }))
    },
  })
}

export function useRejectTechnician() {
  const invalidate = useInvalidateTechnicians()
  return useMutation({
    mutationFn: ({ id, reason }: { id: string; reason: string }) => techniciansApi.reject(id, reason),
    onSuccess: async (technician) => {
      await invalidate()
      toast.success(i18n.t('technicians:toast.rejected', { name: technician.name }))
    },
  })
}

export function useSetTechnicianStatus() {
  const invalidate = useInvalidateTechnicians()
  return useMutation({
    mutationFn: ({ id, status }: { id: string; status: 'active' | 'blocked' }) => techniciansApi.setStatus(id, status),
    onSuccess: async (_result, { status }) => {
      await invalidate()
      toast.success(i18n.t(status === 'blocked' ? 'technicians:toast.blocked' : 'technicians:toast.unblocked'))
    },
  })
}

export function useDeleteTechnician() {
  const invalidate = useInvalidateTechnicians()
  return useMutation({
    mutationFn: (id: string) => techniciansApi.remove(id),
    onSuccess: async () => {
      await invalidate()
      toast.success(i18n.t('technicians:toast.deleted'))
    },
  })
}
