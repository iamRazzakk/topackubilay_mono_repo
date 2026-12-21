import { ConversationModel, type ConversationDocument } from '../../models/chat.model.js';
import { forbidden, notFound } from '../../shared/errors.js';
import { Role, type AuthUser } from '../auth/auth.types.js';
import { actsFor } from '../providers/provider.service.js';

export type ChatSide = 'customer' | 'provider';

/** Which side of the conversation the user is on, or null when not a participant. */
export function sideOf(user: AuthUser, conversation: Pick<ConversationDocument, 'customerId' | 'provider'>): ChatSide | null {
  if (user.role === Role.Customer && String(conversation.customerId) === user.id) return 'customer';
  if (actsFor(user, conversation.provider)) return 'provider';
  return null;
}

/** Loads a conversation the user takes part in (404 / 403 otherwise). */
export async function loadConversationFor(user: AuthUser, conversationId: string): Promise<{ conversation: ConversationDocument; side: ChatSide }> {
  const conversation = await ConversationModel.findById(conversationId);
  if (!conversation) throw notFound('Conversation not found');
  const side = sideOf(user, conversation);
  if (!side) throw forbidden('You are not part of this conversation');
  return { conversation, side };
}
