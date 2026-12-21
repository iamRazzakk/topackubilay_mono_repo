import { Router } from 'express';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { idParams, ok } from '../../shared/http.js';
import { listQuotationsQuery, type ListQuotationsQuery } from './quotations.schemas.js';
import { getQuotation, listQuotations, withdrawQuotation } from './quotations.service.js';

export const quotationsRouter = Router();

quotationsRouter.get('/', authenticate, validate({ query: listQuotationsQuery }), async (request, response) => {
  ok(response, await listQuotations(currentUser(request), query<ListQuotationsQuery>(request)));
});

quotationsRouter.get('/:id', authenticate, validate({ params: idParams }), async (request, response) => {
  ok(response, await getQuotation(currentUser(request), String(request.params.id)));
});

quotationsRouter.post('/:id/withdraw', authenticate, validate({ params: idParams }), async (request, response) => {
  ok(response, await withdrawQuotation(currentUser(request), String(request.params.id)), 'Quotation withdrawn');
});
