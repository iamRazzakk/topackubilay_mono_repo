/**
 * Mirrors backend/src/shared/utils/money.ts (toCents + computeQuotation) so the preview equals what the server stores:
 * labour = round(hours × rate cents), subtotal = labour + parts + materials, VAT = round(subtotal × rate / 100), all in cents.
 */

export interface QuotationInput {
  laborHours: number
  hourlyRate: number
  partsPrice: number
  materialCost: number
  vatRate: number
}

export interface QuotationTotals {
  laborTotal: number
  subtotal: number
  vatAmount: number
  total: number
}

const finiteOrZero = (value: number) => (Number.isFinite(value) && value > 0 ? value : 0)

/** Same as the backend: euros → integer cents. */
export const toCents = (euros: number): number => Math.round(Math.round(finiteOrZero(euros) * 1000) / 10)
const toEuros = (cents: number): number => Math.round(cents) / 100
/** Rounds half up (positive amounts only). */
const roundHalfUp = (value: number) => Math.floor(value + 0.5)

/** Totals in euros, computed in cents exactly like the server. */
export function calculateQuotation(input: QuotationInput): QuotationTotals {
  const hourlyRateCents = toCents(input.hourlyRate)
  const partsCents = toCents(input.partsPrice)
  const materialCents = toCents(input.materialCost)
  const laborCents = roundHalfUp(finiteOrZero(input.laborHours) * hourlyRateCents)
  const subtotalCents = laborCents + partsCents + materialCents
  const vatCents = roundHalfUp((subtotalCents * finiteOrZero(input.vatRate)) / 100)
  return {
    laborTotal: toEuros(laborCents),
    subtotal: toEuros(subtotalCents),
    vatAmount: toEuros(vatCents),
    total: toEuros(subtotalCents + vatCents),
  }
}
