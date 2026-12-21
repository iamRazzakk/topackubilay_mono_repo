import { Pencil, Wallet } from 'lucide-react'
import { useMemo, useState } from 'react'

import { getErrorMessage } from '@/core/api/apiError'
import Alert from '@/core/components/Alert'
import EmptyState from '@/core/components/EmptyState'
import HeroBanner from '@/core/components/HeroBanner'
import SectionCard from '@/core/components/SectionCard'
import StatCard from '@/core/components/StatCard'
import Button from '@/core/components/ui/Button'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import { formatCurrency } from '@/core/utils/format'

import CostsFormModal from '../components/CostsFormModal'
import { costItemsOf, totalOf } from '../costItems'
import { useCostSummary } from '../hooks/useCostSummary'

export default function CostMonitoringPage() {
  const costs = useCostSummary()
  const [isEditing, setIsEditing] = useState(false)

  const items = useMemo(() => costItemsOf(costs.data), [costs.data])
  const total = totalOf(costs.data, items)

  return (
    <>
      <HeroBanner
        title="Cost monitoring"
        subtitle="What running the platform costs each month."
        actions={
          <Button variant="secondary" onClick={() => setIsEditing(true)} disabled={costs.isLoading || costs.isError}>
            <Pencil className="size-4" aria-hidden /> Edit costs
          </Button>
        }
      />

      {costs.isError ? (
        <Alert tone="danger">{getErrorMessage(costs.error)}</Alert>
      ) : (
        <div className="grid gap-6 lg:grid-cols-[minmax(0,20rem)_minmax(0,1fr)]">
          <StatCard
            label="Total monthly cost"
            icon={<Wallet className="size-5" aria-hidden />}
            value={formatCurrency(total)}
            hint={`${items.length} ${items.length === 1 ? 'cost' : 'costs'}`}
            isLoading={costs.isLoading}
            className="h-fit"
          />

          <SectionCard title="Breakdown">
            {costs.isLoading ? (
              <LoadingRegion label="Loading costs" className="space-y-4">
                {Array.from({ length: 4 }, (_, index) => (
                  <div key={index} className="space-y-2">
                    <div className="flex justify-between">
                      <Skeleton className="h-4 w-32" />
                      <Skeleton className="h-4 w-20" />
                    </div>
                    <Skeleton className="h-2 w-full rounded-full" />
                  </div>
                ))}
              </LoadingRegion>
            ) : items.length === 0 ? (
              <EmptyState
                title="No costs yet"
                description="Add hosting, database, API and other monthly costs to track them here."
                action={<Button onClick={() => setIsEditing(true)}>Add costs</Button>}
              />
            ) : (
              <ul className="space-y-4 rounded-xl border border-slate-200 bg-white p-5 dark:border-slate-800 dark:bg-slate-900">
                {items.map((item) => {
                  const share = total > 0 ? (item.amount / total) * 100 : 0
                  return (
                    <li key={item.label}>
                      <div className="flex items-baseline justify-between gap-3 text-sm">
                        <span className="font-medium text-slate-800 dark:text-slate-100">{item.label}</span>
                        <span className="text-slate-600 tabular-nums dark:text-slate-300">
                          {formatCurrency(item.amount)}
                          <span className="ml-2 text-xs text-slate-400">{share.toFixed(0)}%</span>
                        </span>
                      </div>
                      <div
                        className="mt-1.5 h-2 overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800"
                        role="progressbar"
                        aria-label={`${item.label} share of the total`}
                        aria-valuenow={Math.round(share)}
                        aria-valuemin={0}
                        aria-valuemax={100}
                      >
                        <div className="h-full rounded-full bg-primary" style={{ width: `${share}%` }} />
                      </div>
                    </li>
                  )
                })}
              </ul>
            )}
          </SectionCard>
        </div>
      )}

      <CostsFormModal open={isEditing} onClose={() => setIsEditing(false)} summary={costs.data} />
    </>
  )
}
