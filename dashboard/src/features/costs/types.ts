/**
 * GET /costs/summary: a free-form object stored by the admin (e.g. { Hosting: 40, Database: 25 }).
 * The backend adds `total` (sum of the numeric entries) when the stored object has none.
 */
export type CostSummary = Record<string, unknown> & { total?: number }

export interface CostItem {
  label: string
  amount: number
}
