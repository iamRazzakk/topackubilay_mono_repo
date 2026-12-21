import { useState } from 'react'
import { Bar, BarChart, CartesianGrid, Legend, ResponsiveContainer, Tooltip, XAxis, YAxis } from 'recharts'

import Alert from '@/core/components/Alert'
import SectionCard from '@/core/components/SectionCard'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { getErrorMessage } from '@/core/api/apiError'
import { cn } from '@/core/utils/cn'
import { formatCompact, formatCurrency } from '@/core/utils/format'

import { useRevenue } from '../hooks/useRevenue'
import type { RevenuePeriod } from '../types'

const PERIOD_OPTIONS: Array<{ value: RevenuePeriod; label: string }> = [
  { value: 'weekly', label: 'Weekly' },
  { value: 'monthly', label: 'Monthly' },
  { value: 'yearly', label: 'Yearly' },
]

export default function RevenueChart() {
  const [period, setPeriod] = useState<RevenuePeriod>('weekly')
  const { data: series, isLoading, isFetching, isPlaceholderData, error } = useRevenue(period)
  const total = series?.reduce((sum, point) => sum + point.total, 0) ?? 0

  return (
    <SectionCard
      title="Revenue"
      description={series ? `${formatCurrency(total)} in commission and subscriptions over this period` : 'Commission and subscriptions'}
      actions={<ToggleGroup label="Revenue period" value={period} options={PERIOD_OPTIONS} onChange={setPeriod} />}
    >
      {error ? (
        <Alert tone="danger">{getErrorMessage(error)}</Alert>
      ) : isLoading && !series ? (
        <LoadingRegion label="Loading revenue chart" className="rounded-xl bg-white p-4 dark:bg-slate-900">
          <Skeleton className="h-72 w-full" />
        </LoadingRegion>
      ) : (
        <div
          className={cn(
            'h-80 rounded-xl border border-slate-200 bg-white p-4 text-slate-500 transition-opacity dark:border-slate-800 dark:bg-slate-900 dark:text-slate-400',
            isFetching && isPlaceholderData && 'opacity-60',
          )}
        >
          <ResponsiveContainer width="100%" height="100%">
            <BarChart data={series} margin={{ top: 8, right: 8, bottom: 0, left: 0 }}>
              <CartesianGrid vertical={false} stroke="currentColor" strokeOpacity={0.15} />
              <XAxis dataKey="label" tickLine={false} axisLine={false} tick={{ fill: 'currentColor', fontSize: 12 }} />
              <YAxis
                tickLine={false}
                axisLine={false}
                width={56}
                tick={{ fill: 'currentColor', fontSize: 12 }}
                tickFormatter={(value: number) => `€${formatCompact(value)}`}
              />
              <Tooltip
                cursor={{ fill: 'currentColor', fillOpacity: 0.06 }}
                formatter={(value) => formatCurrency(Number(value))}
                contentStyle={{ borderRadius: 12, fontSize: 13 }}
              />
              <Legend iconType="circle" wrapperStyle={{ fontSize: 13 }} />
              <Bar dataKey="commission" name="Commission" stackId="revenue" fill="#AA1C41" />
              <Bar dataKey="subscriptions" name="Subscriptions" stackId="revenue" fill="#E89AAE" radius={[6, 6, 0, 0]} />
            </BarChart>
          </ResponsiveContainer>
        </div>
      )}
    </SectionCard>
  )
}
