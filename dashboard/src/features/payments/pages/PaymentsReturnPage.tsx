import { useQueryClient } from '@tanstack/react-query'
import { useEffect, useRef } from 'react'
import { useTranslation } from 'react-i18next'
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
  const { t } = useTranslation('payments')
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
      toast.success(t('return.saved'))
      goHome()
      return
    }
    if (onboarding === 'refresh') {
      toast.info(t('return.expired'))
      startOnboarding.mutate(undefined, {
        onError: (error) => {
          toast.error(getErrorMessage(error, t('return.openFailed')))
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
      <HeroBanner title={t('return.title')} subtitle={t('return.subtitle')} />
      <LoadingRegion label={t('return.redirecting')} className="space-y-3 rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
        <Skeleton className="h-5 w-48" />
        <Skeleton className="h-4 w-80 max-w-full" />
      </LoadingRegion>
    </>
  )
}
