import { useMutation, useQuery } from '@tanstack/react-query'

import { queryKeys } from '@/core/constants/queryKeys'

import { connectApi } from '../api/connectApi'

export function useConnectStatus() {
  return useQuery({ queryKey: queryKeys.connect.status, queryFn: connectApi.status })
}

/** Opens Stripe's hosted onboarding in this tab. */
export function useStartOnboarding() {
  return useMutation({
    mutationFn: connectApi.onboardingLink,
    onSuccess: ({ url }) => window.location.assign(url),
  })
}

/** Opens the Stripe Express dashboard in a new tab. */
export function useOpenStripeDashboard() {
  return useMutation({
    mutationFn: connectApi.dashboardLink,
    onSuccess: ({ url }) => {
      window.open(url, '_blank', 'noopener,noreferrer')
    },
  })
}
