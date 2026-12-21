import type { CostItem, CostSummary } from './types'

const TOTAL_KEY = 'total'

const isAmount = (value: unknown): value is number => typeof value === 'number' && Number.isFinite(value)

/** Numeric entries except `total`, largest first. */
export function costItemsOf(summary: CostSummary | undefined): CostItem[] {
  if (!summary) return []
  return Object.entries(summary)
    .filter(([label, value]) => label !== TOTAL_KEY && isAmount(value))
    .map(([label, value]) => ({ label, amount: value as number }))
    .sort((first, second) => second.amount - first.amount)
}

export function totalOf(summary: CostSummary | undefined, items: CostItem[]): number {
  if (summary && isAmount(summary.total)) return summary.total
  return items.reduce((sum, item) => sum + item.amount, 0)
}

/** Edited items + the stored non-numeric entries (kept as-is). `total` is left out so the server recomputes it. */
export function toSummaryBody(summary: CostSummary | undefined, items: CostItem[]): Record<string, unknown> {
  const kept = Object.fromEntries(
    Object.entries(summary ?? {}).filter(([label, value]) => label !== TOTAL_KEY && !isAmount(value)),
  )
  return { ...kept, ...Object.fromEntries(items.map((item) => [item.label, item.amount])) }
}
