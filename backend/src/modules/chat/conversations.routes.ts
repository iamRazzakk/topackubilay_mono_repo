import { Router } from 'express';
import { Role } from '../auth/auth.types.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { created, idParams, ok } from '../../shared/http.js';
import { createQuotationBody, type CreateQuotationBody } from '../quotations/quotations.schemas.js';
import {
  listConversationsQuery,
  messagesQuery,
  sendMessageBody,
  startConversationBody,
  type ListConversationsQuery,
  type MessagesQuery,
  type SendMessageBody,
  type StartConversationBody,
} from './chat.schemas.js';
import {
  getConversation,
  listConversations,
  listMessages,
  markConversationRead,
  sendMessage,
  sendQuotation,
  startConversation,
} from './chat.service.js';

export const conversationsRouter = Router();
conversationsRouter.use(authenticate, authorize(Role.Customer, Role.Technician, Role.CompanyAdmin, Role.Employee));

conversationsRouter.get('/', validate({ query: listConversationsQuery }), async (request, response) => {
  ok(response, await listConversations(currentUser(request), query<ListConversationsQuery>(request)));
});

conversationsRouter.post('/', validate({ body: startConversationBody }), async (request, response) => {
  const result = await startConversation(currentUser(request), request.body as StartConversationBody);
  if (result.created) created(response, result.conversation);
  else ok(response, result.conversation);
});

conversationsRouter.get('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await getConversation(currentUser(request), String(request.params.id)));
});

conversationsRouter.get('/:id/messages', validate({ params: idParams, query: messagesQuery }), async (request, response) => {
  ok(response, await listMessages(currentUser(request), String(request.params.id), query<MessagesQuery>(request)));
});

conversationsRouter.post('/:id/messages', validate({ params: idParams, body: sendMessageBody }), async (request, response) => {
  created(response, await sendMessage(currentUser(request), String(request.params.id), request.body as SendMessageBody));
});

conversationsRouter.post('/:id/read', validate({ params: idParams }), async (request, response) => {
  ok(response, await markConversationRead(currentUser(request), String(request.params.id)), 'Conversation marked as read');
});

conversationsRouter.post('/:id/quotations', validate({ params: idParams, body: createQuotationBody }), async (request, response) => {
  created(response, await sendQuotation(currentUser(request), String(request.params.id), request.body as CreateQuotationBody));
});
