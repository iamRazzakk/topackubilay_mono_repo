import { CircleCheck, CircleAlert, ExternalLink, Landmark } from 'lucide-react'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import Badge from '@/core/components/ui/Badge'
import Button from '@/core/components/ui/Button'
import { Skeleton } from '@/core/components/ui/Skeleton'
import { cn } from '@/core/utils/cn'

import { useConnectStatus, useOpenStripeDashboard, useStartOnboarding } from '../hooks/useConnect'

/** Stripe Connect payouts: status + "Set up payouts" / "Open Stripe dashboard". */
export default function PayoutSetupCard({ className }: { className?: string }) {
  const statusQuery = useConnectStatus()
  const startOnboarding = useStartOnboarding()
  const openDashboard = useOpenStripeDashboard()
  const status = statusQuery.data
  const mutationError = startOnboarding.error ?? openDashboard.error

  const state = !status ? null : status.payoutsEnabled ? 'ready' : status.hasAccount ? 'incomplete' : 'missing'

  return (
    <section className={cn('rounded-2xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900', className)}>
      <div className="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div className="flex items-start gap-4">
          <span className="grid size-12 shrink-0 place-items-center rounded-xl bg-primary-soft text-primary dark:bg-primary/20">
            <Landmark className="size-5" aria-hidden />
          </span>
          <div className="min-w-0">
            <div className="flex flex-wrap items-center gap-2">
              <h2 className="font-semibold text-slate-900 dark:text-white">Payouts</h2>
              {state === 'ready' && (
                <Badge tone="success">
                  <CircleCheck className="size-3" aria-hidden /> Active
                </Badge>
              )}
              {state === 'incomplete' && (
                <Badge tone="warning">
                  <CircleAlert className="size-3" aria-hidden /> Action needed
                </Badge>
              )}
              {state === 'missing' && <Badge tone="neutral">Not set up</Badge>}
            </div>
            {statusQuery.isPending ? (
              <Skeleton className="mt-2 h-4 w-64" />
            ) : (
              <p className="mt-1 text-sm text-slate-500 dark:text-slate-400">
                {state === 'ready' && 'Customer payments for completed jobs are paid out to your bank account through Stripe.'}
                {state === 'incomplete' &&
                  (status?.requirementsDue.length
                    ? `Stripe still needs ${status.requirementsDue.length} detail${status.requirementsDue.length === 1 ? '' : 's'} before it can pay you out.`
                    : 'Finish your Stripe onboarding to receive payouts.')}
                {state === 'missing' && 'Connect a bank account through Stripe to receive the money for completed jobs.'}
                {statusQuery.isError && 'Could not load your payout status.'}
              </p>
            )}
          </div>
        </div>

        <div className="flex shrink-0 flex-wrap gap-2">
          {statusQuery.isPending ? (
            <Skeleton className="h-10 w-36" />
          ) : state === 'ready' ? (
            <Button variant="outline" onClick={() => openDashboard.mutate()} isLoading={openDashboard.isPending}>
              Open Stripe dashboard <ExternalLink className="size-3.5" aria-hidden />
            </Button>
          ) : (
            <>
              {state === 'incomplete' && status?.detailsSubmitted && (
                <Button variant="outline" onClick={() => openDashboard.mutate()} isLoading={openDashboard.isPending}>
                  Stripe dashboard
                </Button>
              )}
              <Button onClick={() => startOnboarding.mutate()} isLoading={startOnboarding.isPending || startOnboarding.isSuccess}>
                {state === 'incomplete' ? 'Continue setup' : 'Set up payouts'}
              </Button>
            </>
          )}
        </div>
      </div>
      {(statusQuery.isError || mutationError) && (
        <Alert tone="danger" className="mt-4">
          {getErrorMessage(mutationError ?? statusQuery.error)}
        </Alert>
      )}
    </section>
  )
}
