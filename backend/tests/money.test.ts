import { describe, expect, it } from 'vitest';
import { commissionOf, computeQuotation, toCents, toEuros } from '../src/shared/utils/money.js';

describe('quotation maths (Devis)', () => {
  it('matches the design example with 6% VAT', () => {
    const amounts = computeQuotation({ laborHours: 4, hourlyRateCents: 6500, partsCents: 8000, materialCents: 12000, vatRate: 6 });
    expect(amounts).toEqual({ laborCents: 26000, subtotalCents: 46000, vatCents: 2760, totalCents: 48760 });
  });

  it('applies 21% VAT for homes newer than 10 years', () => {
    const amounts = computeQuotation({ laborHours: 1.5, hourlyRateCents: 16500, partsCents: 0, materialCents: 0, vatRate: 21 });
    expect(amounts.subtotalCents).toBe(24750);
    expect(amounts.vatCents).toBe(5198); // 5197.5 rounded half up
    expect(amounts.totalCents).toBe(29948);
  });

  it('converts euros and cents without float drift', () => {
    expect(toCents(19.99)).toBe(1999);
    expect(toCents(0.1 + 0.2)).toBe(30);
    expect(toEuros(48760)).toBe(487.6);
  });

  it('computes commission in basis points', () => {
    expect(commissionOf(48760, 1000)).toBe(4876);
    expect(commissionOf(48760, 0)).toBe(0);
  });
});
