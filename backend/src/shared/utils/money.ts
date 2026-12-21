/** All money is stored as integer cents; the API speaks euros. */
export const toCents = (euros: number): number => Math.round(Math.round(euros * 1000) / 10);
export const toEuros = (cents: number | null | undefined): number => Math.round(cents ?? 0) / 100;

/** Rounds half up (positive amounts only). */
const roundHalfUp = (value: number) => Math.floor(value + 0.5);

export interface QuotationInput {
  laborHours: number;
  hourlyRateCents: number;
  partsCents: number;
  materialCents: number;
  vatRate: number; // 6 or 21
}

export interface QuotationAmounts {
  laborCents: number;
  subtotalCents: number;
  vatCents: number;
  totalCents: number;
}

/** Server-side Devis maths: labour × rate + parts + materials, then VAT. */
export function computeQuotation(input: QuotationInput): QuotationAmounts {
  const laborCents = roundHalfUp(input.laborHours * input.hourlyRateCents);
  const subtotalCents = laborCents + input.partsCents + input.materialCents;
  const vatCents = roundHalfUp((subtotalCents * input.vatRate) / 100);
  return { laborCents, subtotalCents, vatCents, totalCents: subtotalCents + vatCents };
}

/** Commission in basis points (1000 = 10%). */
export const commissionOf = (totalCents: number, bps: number): number => roundHalfUp((totalCents * bps) / 10_000);
