import { emitToConversation } from '../../infra/realtime/emitter.js';
import type { ConversationDocument } from '../../models/chat.model.js';
import { QuotationModel, type QuotationDocument } from '../../models/quotation.model.js';
import { conflict, forbidden, notFound } from '../../shared/errors.js';
import { paginate } from '../../shared/http.js';
import { computeQuotation, toCents } from '../../shared/utils/money.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { actsFor, providerRefFor, providerSummary } from '../providers/provider.service.js';
import { toPublicQuotation } from './quotation.presenter.js';
import type { CreateQuotationBody, ListQuotationsQuery } from './quotations.schemas.js';

/**
 * Creates a quotation (Devis) inside a conversation. Totals are always computed here.
 * The caller (chat service) posts the matching chat message and emits socket events.
 */
export async function createQuotation(user: AuthUser, conversation: ConversationDocument, input: CreateQuotationBody): Promise<QuotationDocument> {
  if (!actsFor(user, conversation.provider)) throw forbidden('Only the provider can send a quotation');
  const hourlyRateCents = toCents(input.hourlyRate);
  const partsCents = toCents(input.partsPrice);
  const materialCents = toCents(input.materialCost);
  const amounts = computeQuotation({
    laborHours: input.laborHours,
    hourlyRateCents,
    partsCents,
    materialCents,
    vatRate: input.vatRate,
  });
  return QuotationModel.create({
    conversationId: conversation._id,
    customerId: conversation.customerId,
    provider: { type: conversation.provider.type, id: conversation.provider.id },
    createdBy: user.id,
    assetId: conversation.assetId ?? undefined,
    title: input.title ?? conversation.title ?? 'Quotation',
    description: input.description,
    laborHours: input.laborHours,
    hourlyRateCents,
    partsCents,
    materialCents,
    vatRate: input.vatRate,
    ...amounts,
    currency: 'eur',
    status: 'sent',
  });
}

/** Quotation with the provider's display name (quotations_page.json). */
export async function toListedQuotation(quotation: QuotationDocument) {
  const base = toPublicQuotation(quotation);
  const summary = await providerSummary(quotation.provider);
  return { ...base, provider: { ...base.provider, name: summary.name } };
}

function scopeFor(user: AuthUser): Record<string, unknown> {
  if (user.role === Role.Customer) return { customerId: user.id };
  const provider = providerRefFor(user);
  if (provider) return { 'provider.type': provider.type, 'provider.id': provider.id };
  throw forbidden('Quotations are only available to customers and providers');
}

/** Customer: received quotations. Provider: sent quotations. */
export async function listQuotations(user: AuthUser, options: ListQuotationsQuery) {
  const filter = scopeFor(user);
  if (options.status) filter.status = options.status;
  return paginate<QuotationDocument, Awaited<ReturnType<typeof toListedQuotation>>>(
    QuotationModel,
    filter,
    { page: options.page, limit: options.limit },
    toListedQuotation,
  );
}

/** Loads a quotation the user is a party to (404 otherwise). */
export async function loadQuotationFor(user: AuthUser, id: string): Promise<QuotationDocument> {
  const quotation = await QuotationModel.findById(id);
  if (!quotation) throw notFound('Quotation not found');
  const isCustomer = user.role === Role.Customer && String(quotation.customerId) === user.id;
  if (!isCustomer && !actsFor(user, quotation.provider)) throw notFound('Quotation not found');
  return quotation;
}

export async function getQuotation(user: AuthUser, id: string) {
  return toListedQuotation(await loadQuotationFor(user, id));
}

/** Provider withdraws a quotation that is still `sent`. */
export async function withdrawQuotation(user: AuthUser, id: string, conversationId?: string) {
  const quotation = await loadQuotationFor(user, id);
  if (conversationId && String(quotation.conversationId) !== conversationId) throw notFound('Quotation not found');
  if (!actsFor(user, quotation.provider)) throw forbidden('Only the provider can withdraw this quotation');
  const updated = await QuotationModel.findOneAndUpdate(
    { _id: quotation._id, status: 'sent' },
    { $set: { status: 'withdrawn', respondedAt: new Date() } },
    { new: true },
  );
  if (!updated) throw conflict(`Only a sent quotation can be withdrawn (current status: ${quotation.status})`);
  const publicQuotation = toPublicQuotation(updated);
  emitToConversation(String(updated.conversationId), 'quotation:updated', {
    conversationId: String(updated.conversationId),
    quotation: publicQuotation,
  });
  await notifyUsers([String(updated.customerId)], {
    type: 'quotation.withdrawn',
    title: 'Quotation withdrawn',
    body: `${updated.title} is no longer available`,
    data: { conversationId: String(updated.conversationId), quotationId: updated.id as string },
  });
  return publicQuotation;
}
