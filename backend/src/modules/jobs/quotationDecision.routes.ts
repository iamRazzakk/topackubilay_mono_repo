import { Router } from 'express';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { requireIdempotency } from '../../shared/middlewares/idempotency.js';
import { validate } from '../../shared/middlewares/validate.js';
import { idParams, ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import { acceptQuotation, declineQuotation } from './quotationDecision.service.js';

/** Mounted on /quotations next to quotationsRouter: the customer's decision on a Devis. */
export const quotationDecisionRouter = Router();

quotationDecisionRouter.post('/:id/accept', authenticate, authorize(Role.Customer), validate({ params: idParams }), requireIdempotency, async (request, response) => {
  ok(response, await acceptQuotation(currentUser(request), String(request.params.id)), 'Quotation accepted');
});

quotationDecisionRouter.post('/:id/decline', authenticate, authorize(Role.Customer), validate({ params: idParams }), async (request, response) => {
  ok(response, await declineQuotation(currentUser(request), String(request.params.id)), 'Quotation declined');
});
