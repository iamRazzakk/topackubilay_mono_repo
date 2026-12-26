import { useTranslation } from 'react-i18next'

import { cn } from '@/core/utils/cn'
import { formatCurrency, formatNumber } from '@/core/utils/format'

import type { QuotationInput, QuotationTotals } from '../quotationTotals'

export interface QuotationBreakdownProps {
  values: QuotationInput & QuotationTotals
  currency?: string
  className?: string
}

/** Labour, parts, materials, subtotal, VAT and total (euros). */
export default function QuotationBreakdown({ values, currency = 'EUR', className }: QuotationBreakdownProps) {
  const { t } = useTranslation('conversations')
  const money = (value: number) => formatCurrency(value, currency)
  const rows = [
    { key: 'labour', label: t('breakdown.labour', { hours: formatNumber(values.laborHours), rate: money(values.hourlyRate) }), value: values.laborTotal },
    { key: 'parts', label: t('breakdown.parts'), value: values.partsPrice },
    { key: 'materials', label: t('breakdown.materials'), value: values.materialCost },
  ]
  return (
    <dl className={cn('space-y-1.5 text-sm', className)}>
      {rows.map((row) => (
        <div key={row.key} className="flex justify-between gap-4 text-slate-600 dark:text-slate-300">
          <dt>{row.label}</dt>
          <dd className="tabular-nums">{money(row.value)}</dd>
        </div>
      ))}
      <div className="flex justify-between gap-4 border-t border-slate-200 pt-1.5 font-medium text-slate-800 dark:border-slate-700 dark:text-slate-100">
        <dt>{t('breakdown.subtotal')}</dt>
        <dd className="tabular-nums">{money(values.subtotal)}</dd>
      </div>
      <div className="flex justify-between gap-4 text-slate-600 dark:text-slate-300">
        <dt>{t('breakdown.vat', { rate: values.vatRate })}</dt>
        <dd className="tabular-nums">{money(values.vatAmount)}</dd>
      </div>
      <div className="flex justify-between gap-4 border-t border-slate-200 pt-1.5 text-base font-semibold text-slate-900 dark:border-slate-700 dark:text-white">
        <dt>{t('breakdown.total')}</dt>
        <dd className="tabular-nums">{money(values.total)}</dd>
      </div>
    </dl>
  )
}
