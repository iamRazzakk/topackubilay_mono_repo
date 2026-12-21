import { useQueryClient } from '@tanstack/react-query'
import { useEffect, useRef } from 'react'
import { useNavigate, useSearchParams } from 'react-router'

import { ROUTES } from '@/app/router/routes'
import { getErrorMessage } from '@/core/api/apiError'
import HeroBanner from '@/core/components/HeroBanner'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import { queryKeys } from '@/core/constants/queryKeys'
import { toast } from '@/core/store/toastStore'

import { useStartOnboarding } from '../hooks/useConnect'

/** Stripe sends the admin back to /company/payments?onboarding=done|refresh. */
export default function PaymentsReturnPage() {
  const [searchParams] = useSearchParams()
  const navigate = useNavigate()
  const queryClient = useQueryClient()
  const startOnboarding = useStartOnboarding()
  const handled = useRef(false)
  const onboarding = searchParams.get('onboarding')

  useEffect(() => {
    if (handled.current) return
    handled.current = true
    const goHome = () => navigate(ROUTES.COMPANY_OVERVIEW, { replace: true })

    if (onboarding === 'done') {
      void queryClient.invalidateQueries({ queryKey: queryKeys.connect.status })
      toast.success('Payout details saved. Stripe may take a few minutes to verify them.')
      goHome()
      return
    }
    if (onboarding === 'refresh') {
      toast.info('Your Stripe link expired. Opening a fresh one…')
      startOnboarding.mutate(undefined, {
        onError: (error) => {
          toast.error(getErrorMessage(error, 'Could not open Stripe. Try again from the overview page.'))
          goHome()
        },
      })
      return
    }
    goHome()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  return (
    <>
      <HeroBanner title="Payouts" subtitle="Taking you back…" />
      <LoadingRegion label="Redirecting" className="space-y-3 rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
        <Skeleton className="h-5 w-48" />
        <Skeleton className="h-4 w-80 max-w-full" />
      </LoadingRegion>
    </>
  )
}
