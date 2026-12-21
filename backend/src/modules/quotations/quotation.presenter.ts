import type { QuotationDocument } from '../../models/quotation.model.js';
import { toEuros } from '../../shared/utils/money.js';

/** Public quotation (Devis) shape; see App/test/fixtures/message_with_quotation.json. */
export function toPublicQuotation(quotation: QuotationDocument) {
  return {
    id: quotation.id as string,
    title: quotation.title,
    description: quotation.description ?? undefined,
    laborHours: quotation.laborHours,
    hourlyRate: toEuros(quotation.hourlyRateCents),
    partsPrice: toEuros(quotation.partsCents),
    materialCost: toEuros(quotation.materialCents),
    vatRate: quotation.vatRate,
    laborTotal: toEuros(quotation.laborCents),
    subtotal: toEuros(quotation.subtotalCents),
    vatAmount: toEuros(quotation.vatCents),
    total: toEuros(quotation.totalCents),
    currency: (quotation.currency ?? 'eur').toUpperCase(),
    status: quotation.status,
    conversationId: String(quotation.conversationId),
    assetId: quotation.assetId ? String(quotation.assetId) : undefined,
    customerId: String(quotation.customerId),
    provider: { type: quotation.provider.type, id: String(quotation.provider.id) },
    jobId: quotation.jobId ? String(quotation.jobId) : undefined,
    respondedAt: quotation.respondedAt ?? undefined,
    createdAt: quotation.createdAt,
  };
}

export type PublicQuotation = ReturnType<typeof toPublicQuotation>;
