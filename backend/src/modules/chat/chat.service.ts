import { Types } from 'mongoose';
import { emitToConversation } from '../../infra/realtime/emitter.js';
import { getSignedUrl, isValidKey } from '../../infra/storage/storage.js';
import { AssetModel } from '../../models/asset.model.js';
import { ServiceCategoryModel } from '../../models/catalog.model.js';
import { ConversationModel, MessageModel, type ConversationDocument, type MessageDocument } from '../../models/chat.model.js';
import { CompanyModel } from '../../models/company.model.js';
import { QuotationModel, type QuotationDocument } from '../../models/quotation.model.js';
import { ProviderType } from '../../models/shared.js';
import { UserModel } from '../../models/user.model.js';
import { getPublicUrl } from '../../infra/storage/storage.js';
import { badRequest, forbidden, notFound } from '../../shared/errors.js';
import { paginate, searchRegex, type Page } from '../../shared/http.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { notifyUsers } from '../notifications/notify.js';
import { providerRefFor, providerSummary, providerUserIds, type ProviderRef } from '../providers/provider.service.js';
import { toPublicQuotation, type PublicQuotation } from '../quotations/quotation.presenter.js';
import type { CreateQuotationBody } from '../quotations/quotations.schemas.js';
import { createQuotation, withdrawQuotation } from '../quotations/quotations.service.js';
import { assertCanSendMessage } from '../subscriptions/entitlements.js';
import { loadConversationFor, type ChatSide } from './chat.access.js';
import type { ListConversationsQuery, MessagesQuery, SendMessageBody, StartConversationBody } from './chat.schemas.js';

const otherSide = (side: ChatSide): ChatSide => (side === 'customer' ? 'provider' : 'customer');

// ---------------------------------------------------------------------------
// Presenters
// ---------------------------------------------------------------------------

export interface Counterpart {
  type: 'customer' | 'technician' | 'company';
  id: string;
  name: string;
  avatar?: string;
  profession?: string;
}

async function counterpartOf(conversation: ConversationDocument, side: ChatSide): Promise<Counterpart> {
  if (side === 'customer') {
    const summary = await providerSummary(conversation.provider);
    return {
      type: summary.type,
      id: summary.id,
      name: summary.name,
      avatar: summary.avatar,
      profession: conversation.category ?? undefined,
    };
  }
  const customer = await UserModel.findById(conversation.customerId).select('name avatarKey').lean();
  return {
    type: 'customer',
    id: String(conversation.customerId),
    name: customer?.name ?? 'Customer',
    avatar: getPublicUrl(customer?.avatarKey),
  };
}

/** conversation.json / conversations_page_customer.json shape, seen from `side`. */
export async function toPublicConversation(conversation: ConversationDocument, side: ChatSide) {
  const counterpart = await counterpartOf(conversation, side);
  const lastMessage = conversation.lastMessage?.at
    ? { text: conversation.lastMessage.text ?? '', createdAt: conversation.lastMessage.at }
    : null;
  return {
    id: conversation.id as string,
    title: conversation.title ?? counterpart.name,
    category: conversation.category ?? undefined,
    assetId: conversation.assetId ? String(conversation.assetId) : undefined,
    jobId: conversation.jobId ? String(conversation.jobId) : undefined,
    lastMessage,
    unreadCount: conversation.unread?.[side] ?? 0,
    updatedAt: conversation.updatedAt,
    counterpart,
  };
}
export type PublicConversation = Awaited<ReturnType<typeof toPublicConversation>>;

/** messages_page.json item shape (resolves sender names and quotations in batch). */
export async function toPublicMessages(messages: MessageDocument[]) {
  const senderIds = [...new Set(messages.map((message) => String(message.senderId)))];
  const quotationIds = [...new Set(messages.filter((message) => message.quotationId).map((message) => String(message.quotationId)))];
  const [senders, quotations] = await Promise.all([
    senderIds.length ? UserModel.find({ _id: { $in: senderIds } }).select('name').lean() : Promise.resolve([]),
    quotationIds.length ? QuotationModel.find({ _id: { $in: quotationIds } }) : Promise.resolve([] as QuotationDocument[]),
  ]);
  const names = new Map(senders.map((sender) => [String(sender._id), sender.name]));
  const quotationById = new Map<string, PublicQuotation>(quotations.map((quotation) => [quotation.id as string, toPublicQuotation(quotation)]));

  return messages.map((message) => {
    const quotation = message.quotationId ? quotationById.get(String(message.quotationId)) : undefined;
    return {
      id: message.id as string,
      conversationId: String(message.conversationId),
      sender: message.senderSide as ChatSide,
      senderId: String(message.senderId),
      senderName: names.get(String(message.senderId)) ?? '',
      text: message.text ?? '',
      ...(quotation ? { quotation } : {}),
      attachments: (message.attachments ?? []).map((attachment) => ({
        key: attachment.key,
        name: attachment.name ?? undefined,
        contentType: attachment.contentType ?? undefined,
        url: getSignedUrl(attachment.key),
      })),
      isRead: Boolean(message.readAt),
      readAt: message.readAt ?? undefined,
      createdAt: message.createdAt,
    };
  });
}
export type PublicMessage = Awaited<ReturnType<typeof toPublicMessages>>[number];

// ---------------------------------------------------------------------------
// Conversations
// ---------------------------------------------------------------------------

function sideFor(user: AuthUser): { side: ChatSide; filter: Record<string, unknown> } {
  if (user.role === Role.Customer) return { side: 'customer', filter: { customerId: user.id } };
  const provider = providerRefFor(user);
  if (!provider) throw forbidden('Chat is only available to customers and providers');
  return { side: 'provider', filter: { 'provider.type': provider.type, 'provider.id': provider.id } };
}

export async function listConversations(user: AuthUser, options: ListConversationsQuery): Promise<Page<PublicConversation>> {
  const { side, filter } = sideFor(user);
  const search = searchRegex(options.search);
  if (search) filter.$or = [{ title: search }, { category: search }];
  return paginate<ConversationDocument, PublicConversation>(
    ConversationModel,
    filter,
    { page: options.page, limit: options.limit, sort: { updatedAt: -1 } },
    (conversation) => toPublicConversation(conversation, side),
  );
}

export async function getConversation(user: AuthUser, id: string) {
  const { conversation, side } = await loadConversationFor(user, id);
  return toPublicConversation(conversation, side);
}

/**
 * Returns the thread for customer + provider (+ asset), creating it when missing.
 * One thread per combination (unique index); concurrent creates fall back to the existing one.
 */
export async function openConversation(input: {
  customerId: string;
  provider: ProviderRef;
  assetId?: string;
}): Promise<{ conversation: ConversationDocument; created: boolean }> {
  const filter = {
    customerId: new Types.ObjectId(input.customerId),
    'provider.id': new Types.ObjectId(input.provider.id),
    assetId: input.assetId ? new Types.ObjectId(input.assetId) : null,
  };
  const existing = await ConversationModel.findOne(filter);
  if (existing) return { conversation: existing, created: false };

  let title: string | undefined;
  let category: string | undefined;
  if (input.assetId) {
    const asset = await AssetModel.findById(input.assetId).select('name categoryId').lean();
    title = asset?.name;
    if (asset?.categoryId) {
      const found = await ServiceCategoryModel.findById(asset.categoryId).select('name').lean();
      category = found?.name;
    }
  }
  try {
    const conversation = await ConversationModel.create({
      customerId: input.customerId,
      provider: { type: input.provider.type, id: input.provider.id },
      assetId: input.assetId,
      title,
      category,
    });
    return { conversation, created: true };
  } catch (error) {
    if ((error as { code?: number }).code !== 11000) throw error;
    const conversation = await ConversationModel.findOne(filter);
    if (!conversation) throw error;
    return { conversation, created: false };
  }
}

async function assertAssetOf(customerId: string, assetId: string): Promise<void> {
  const exists = await AssetModel.exists({ _id: assetId, customerId, deletedAt: null });
  if (!exists) throw notFound('Asset not found');
}

/** POST /conversations: providers start with customerId(+assetId); customers with providerType+providerId(+assetId). */
export async function startConversation(user: AuthUser, body: StartConversationBody) {
  let customerId: string;
  let provider: ProviderRef;
  let side: ChatSide;

  if (user.role === Role.Customer) {
    if (!body.providerType || !body.providerId) throw badRequest('providerType and providerId are required');
    if (body.providerType === ProviderType.Technician) {
      const technician = await UserModel.exists({ _id: body.providerId, role: Role.Technician, deletedAt: null });
      if (!technician) throw notFound('Technician not found');
    } else {
      const company = await CompanyModel.exists({ _id: body.providerId, deletedAt: null });
      if (!company) throw notFound('Company not found');
    }
    customerId = user.id;
    provider = { type: body.providerType, id: body.providerId };
    side = 'customer';
  } else {
    const own = providerRefFor(user);
    if (!own) throw forbidden('Chat is only available to customers and providers');
    if (!body.customerId) throw badRequest('customerId is required');
    const customer = await UserModel.exists({ _id: body.customerId, role: Role.Customer, deletedAt: null });
    if (!customer) throw notFound('Customer not found');
    customerId = body.customerId;
    provider = own;
    side = 'provider';
  }
  if (body.assetId) await assertAssetOf(customerId, body.assetId);

  const { conversation, created } = await openConversation({ customerId, provider, assetId: body.assetId });
  return { conversation: await toPublicConversation(conversation, side), created };
}

/** Company "available work" → open a thread with the asset's customer. */
export async function openAssetConversation(user: AuthUser, assetId: string) {
  const provider = providerRefFor(user);
  if (!provider) throw forbidden();
  const asset = await AssetModel.findOne({ _id: assetId, deletedAt: null }).select('customerId').lean();
  if (!asset) throw notFound('Asset not found');
  const { conversation, created } = await openConversation({ customerId: String(asset.customerId), provider, assetId });
  return { conversation: await toPublicConversation(conversation, 'provider'), created };
}

// ---------------------------------------------------------------------------
// Messages
// ---------------------------------------------------------------------------

/** Cursor page: the `limit` messages before `before` (chronological inside the page); nextCursor loads older ones. */
export async function listMessages(user: AuthUser, conversationId: string, options: MessagesQuery) {
  const { conversation } = await loadConversationFor(user, conversationId);
  const filter: Record<string, unknown> = { conversationId: conversation._id };
  if (options.before) filter._id = { $lt: new Types.ObjectId(options.before) };
  const docs = await MessageModel.find(filter)
    .sort({ _id: -1 })
    .limit(options.limit + 1);
  const hasMore = docs.length > options.limit;
  const page = docs.slice(0, options.limit);
  const nextCursor = hasMore ? ((page[page.length - 1]?.id as string | undefined) ?? null) : null;
  const items = await toPublicMessages(page.reverse());
  return { items, nextCursor };
}

async function recipientsOf(conversation: ConversationDocument, side: ChatSide): Promise<string[]> {
  return side === 'customer' ? [String(conversation.customerId)] : providerUserIds(conversation.provider);
}

/** Writes the message, updates the thread (last message + other side's unread) and emits `message:new`. */
async function postMessage(
  conversation: ConversationDocument,
  user: AuthUser,
  side: ChatSide,
  content: { text: string; attachments?: SendMessageBody['attachments']; quotationId?: string },
): Promise<PublicMessage> {
  const message = await MessageModel.create({
    conversationId: conversation._id,
    senderId: user.id,
    senderSide: side,
    text: content.text,
    quotationId: content.quotationId,
    attachments: content.attachments ?? [],
  });
  const preview = content.text || (content.attachments?.length ? 'Attachment' : '');
  await ConversationModel.updateOne(
    { _id: conversation._id },
    {
      $set: { lastMessage: { text: preview, at: message.createdAt, senderId: message.senderId } },
      $inc: { [`unread.${otherSide(side)}`]: 1 },
    },
  );
  const [publicMessage] = await toPublicMessages([message]);
  const conversationId = conversation.id as string;
  emitToConversation(conversationId, 'message:new', { conversationId, message: publicMessage });
  return publicMessage!;
}

export async function sendMessage(user: AuthUser, conversationId: string, body: SendMessageBody): Promise<PublicMessage> {
  const { conversation, side } = await loadConversationFor(user, conversationId);
  for (const attachment of body.attachments ?? []) {
    if (!isValidKey(attachment.key)) throw badRequest('Invalid attachment key', [{ field: 'attachments', message: 'Invalid file key' }]);
  }
  if (side === 'customer') await assertCanSendMessage(user.id);

  const message = await postMessage(conversation, user, side, { text: body.text ?? '', attachments: body.attachments });
  await notifyUsers(await recipientsOf(conversation, otherSide(side)), {
    type: 'chat.message',
    title: message.senderName || 'New message',
    body: message.text || 'Sent an attachment',
    data: { conversationId: message.conversationId, messageId: message.id },
  });
  return message;
}

/** Resets my unread counter and marks the other side's messages as read. */
export async function markConversationRead(user: AuthUser, conversationId: string) {
  const { conversation, side } = await loadConversationFor(user, conversationId);
  const readAt = new Date();
  await Promise.all([
    ConversationModel.updateOne({ _id: conversation._id }, { $set: { [`unread.${side}`]: 0 } }, { timestamps: false }),
    MessageModel.updateMany(
      { conversationId: conversation._id, senderSide: otherSide(side), readAt: null },
      { $set: { readAt } },
      { timestamps: false },
    ),
  ]);
  const id = conversation.id as string;
  emitToConversation(id, 'message:read', { conversationId: id, side, readAt });
  return { conversationId: id, side, readAt, unreadCount: 0 };
}

// ---------------------------------------------------------------------------
// Quotations inside a conversation
// ---------------------------------------------------------------------------

export async function sendQuotation(user: AuthUser, conversationId: string, body: CreateQuotationBody) {
  const { conversation, side } = await loadConversationFor(user, conversationId);
  if (side !== 'provider') throw forbidden('Only the provider can send a quotation');

  const quotation = await createQuotation(user, conversation, body);
  const publicQuotation = toPublicQuotation(quotation);
  const message = await postMessage(conversation, user, side, { text: `Quotation: ${quotation.title}`, quotationId: quotation.id as string });
  const id = conversation.id as string;
  emitToConversation(id, 'quotation:updated', { conversationId: id, quotation: publicQuotation });
  await notifyUsers([String(conversation.customerId)], {
    type: 'quotation.received',
    title: 'New quotation received',
    body: `${quotation.title} · €${publicQuotation.total.toFixed(2)}`,
    data: { conversationId: id, messageId: message.id },
  });
  return { quotation: publicQuotation, message };
}

export async function withdrawConversationQuotation(user: AuthUser, conversationId: string, quotationId: string) {
  await loadConversationFor(user, conversationId);
  return withdrawQuotation(user, quotationId, conversationId);
}
