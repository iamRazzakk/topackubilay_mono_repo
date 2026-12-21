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
  const money = (value: number) => formatCurrency(value, currency)
  const rows = [
    { label: `Labour (${formatNumber(values.laborHours)} h × ${money(values.hourlyRate)})`, value: values.laborTotal },
    { label: 'Parts', value: values.partsPrice },
    { label: 'Materials', value: values.materialCost },
  ]
  return (
    <dl className={cn('space-y-1.5 text-sm', className)}>
      {rows.map((row) => (
        <div key={row.label} className="flex justify-between gap-4 text-slate-600 dark:text-slate-300">
          <dt>{row.label}</dt>
          <dd className="tabular-nums">{money(row.value)}</dd>
        </div>
      ))}
      <div className="flex justify-between gap-4 border-t border-slate-200 pt-1.5 font-medium text-slate-800 dark:border-slate-700 dark:text-slate-100">
        <dt>Subtotal (excl. VAT)</dt>
        <dd className="tabular-nums">{money(values.subtotal)}</dd>
      </div>
      <div className="flex justify-between gap-4 text-slate-600 dark:text-slate-300">
        <dt>VAT {values.vatRate}%</dt>
        <dd className="tabular-nums">{money(values.vatAmount)}</dd>
      </div>
      <div className="flex justify-between gap-4 border-t border-slate-200 pt-1.5 text-base font-semibold text-slate-900 dark:border-slate-700 dark:text-white">
        <dt>Total (incl. VAT)</dt>
        <dd className="tabular-nums">{money(values.total)}</dd>
      </div>
    </dl>
  )
}
