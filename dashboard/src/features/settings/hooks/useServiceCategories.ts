import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'
import { toast } from '@/core/store/toastStore'

import { serviceCategoriesApi, type ServiceCategoryBody } from '../api/serviceCategoriesApi'

export function useServiceCategories() {
  return useQuery({ queryKey: queryKeys.serviceCategories.all, queryFn: serviceCategoriesApi.list })
}

function useInvalidateCategories() {
  const queryClient = useQueryClient()
  return () => queryClient.invalidateQueries({ queryKey: queryKeys.serviceCategories.all })
}

export function useCreateServiceCategory() {
  const invalidate = useInvalidateCategories()
  return useMutation({
    mutationFn: (body: ServiceCategoryBody) => serviceCategoriesApi.create(body),
    onSuccess: (category) => {
      void invalidate()
      toast.success(`“${category.name}” added`)
    },
  })
}

export function useUpdateServiceCategory() {
  const invalidate = useInvalidateCategories()
  return useMutation({
    mutationFn: ({ id, body }: { id: string; body: Partial<ServiceCategoryBody> }) => serviceCategoriesApi.update(id, body),
    onSuccess: () => {
      void invalidate()
      toast.success('Category updated')
    },
  })
}

export function useDeleteServiceCategory() {
  const invalidate = useInvalidateCategories()
  return useMutation({
    mutationFn: (id: string) => serviceCategoriesApi.remove(id),
    onSuccess: () => {
      void invalidate()
      toast.success('Category deleted')
    },
  })
}
