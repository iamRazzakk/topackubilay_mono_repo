import { Router } from 'express';
import { Role } from '../auth/auth.types.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { created, idParams, ok } from '../../shared/http.js';
import { createQuotationBody, type CreateQuotationBody } from '../quotations/quotations.schemas.js';
import {
  listConversationsQuery,
  messagesQuery,
  quotationParams,
  sendMessageBody,
  type ListConversationsQuery,
  type MessagesQuery,
  type SendMessageBody,
} from './chat.schemas.js';
import {
  listConversations,
  listMessages,
  markConversationRead,
  sendMessage,
  sendQuotation,
  withdrawConversationQuotation,
} from './chat.service.js';

/** Company dashboard aliases of the chat API, scoped to the admin's company (via the token). */
export const companyConversationsRouter = Router();
companyConversationsRouter.use(authenticate, authorize(Role.CompanyAdmin));

companyConversationsRouter.get('/', validate({ query: listConversationsQuery }), async (request, response) => {
  ok(response, await listConversations(currentUser(request), query<ListConversationsQuery>(request)));
});

companyConversationsRouter.get('/:id/messages', validate({ params: idParams, query: messagesQuery }), async (request, response) => {
  ok(response, await listMessages(currentUser(request), String(request.params.id), query<MessagesQuery>(request)));
});

companyConversationsRouter.post('/:id/messages', validate({ params: idParams, body: sendMessageBody }), async (request, response) => {
  created(response, await sendMessage(currentUser(request), String(request.params.id), request.body as SendMessageBody));
});

companyConversationsRouter.post('/:id/quotations', validate({ params: idParams, body: createQuotationBody }), async (request, response) => {
  created(response, await sendQuotation(currentUser(request), String(request.params.id), request.body as CreateQuotationBody));
});

companyConversationsRouter.post('/:id/quotations/:quotationId/withdraw', validate({ params: quotationParams }), async (request, response) => {
  const quotation = await withdrawConversationQuotation(currentUser(request), String(request.params.id), String(request.params.quotationId));
  ok(response, quotation, 'Quotation withdrawn');
});

companyConversationsRouter.post('/:id/read', validate({ params: idParams }), async (request, response) => {
  ok(response, await markConversationRead(currentUser(request), String(request.params.id)), 'Conversation marked as read');
});
