import { useState } from 'react'
import { useTranslation } from 'react-i18next'
import { Bar, BarChart, CartesianGrid, Legend, ResponsiveContainer, Tooltip, XAxis, YAxis } from 'recharts'

import Alert from '@/core/components/Alert'
import SectionCard from '@/core/components/SectionCard'
import { LoadingRegion, Skeleton } from '@/core/components/ui/Skeleton'
import ToggleGroup from '@/core/components/ui/ToggleGroup'
import { getErrorMessage } from '@/core/api/apiError'
import { localeOf } from '@/core/i18n'
import { cn } from '@/core/utils/cn'
import { formatCompact, formatCurrency } from '@/core/utils/format'

import { useRevenue } from '../hooks/useRevenue'
import type { RevenuePeriod, RevenuePoint } from '../types'

const PERIODS: RevenuePeriod[] = ['weekly', 'monthly', 'yearly']

/**
 * Axis label in the current language, read from the bucket's date: `YYYY-MM-DD` → weekday,
 * `YYYY-MM` → month, anything else (a year) as is. Placeholder data from the previous period stays right.
 */
function axisLabel(point: RevenuePoint, locale: string): string {
  const isDay = /^\d{4}-\d{2}-\d{2}$/.test(point.date)
  const isMonth = /^\d{4}-\d{2}$/.test(point.date)
  if (!isDay && !isMonth) return point.label
  const date = new Date(`${isMonth ? `${point.date}-01` : point.date}T00:00:00Z`)
  if (Number.isNaN(date.getTime())) return point.label
  const options: Intl.DateTimeFormatOptions = isDay ? { weekday: 'short' } : { month: 'short' }
  return new Intl.DateTimeFormat(locale, { ...options, timeZone: 'UTC' }).format(date)
}

export default function RevenueChart() {
  const [period, setPeriod] = useState<RevenuePeriod>('weekly')
  const { t, i18n } = useTranslation('overview')
  const { data: series, isLoading, isFetching, isPlaceholderData, error } = useRevenue(period)
  const locale = localeOf(i18n.language)
  const chartData = series?.map((point) => ({ ...point, label: axisLabel(point, locale) }))
  const periodOptions = PERIODS.map((value) => ({ value, label: t(`chart.periods.${value}`) }))
  const total = series?.reduce((sum, point) => sum + point.total, 0) ?? 0

  return (
    <SectionCard
      title={t('chart.title')}
      description={series ? t('chart.description', { amount: formatCurrency(total) }) : t('chart.descriptionEmpty')}
      actions={<ToggleGroup label={t('chart.periodLabel')} value={period} options={periodOptions} onChange={setPeriod} />}
    >
      {error ? (
        <Alert tone="danger">{getErrorMessage(error)}</Alert>
      ) : isLoading && !series ? (
        <LoadingRegion label={t('chart.loading')} className="rounded-xl bg-white p-4 dark:bg-slate-900">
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
            <BarChart data={chartData} margin={{ top: 8, right: 8, bottom: 0, left: 0 }}>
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
              <Bar dataKey="commission" name={t('chart.commission')} stackId="revenue" fill="#AA1C41" />
              <Bar dataKey="subscriptions" name={t('chart.subscriptions')} stackId="revenue" fill="#E89AAE" radius={[6, 6, 0, 0]} />
            </BarChart>
          </ResponsiveContainer>
        </div>
      )}
    </SectionCard>
  )
}
