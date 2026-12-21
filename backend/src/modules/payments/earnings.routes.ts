import { Router } from 'express';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { requireIdempotency } from '../../shared/middlewares/idempotency.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import { payoutsQuery, type PayoutsQuery } from './payments.schemas.js';
import { earningsSummary, listRecipientPayouts, withdrawAvailable } from './payout.service.js';

export const earningsRouter = Router();
earningsRouter.use(authenticate, authorize(Role.Technician, Role.CompanyAdmin));

earningsRouter.get('/summary', async (request, response) => {
  ok(response, await earningsSummary(currentUser(request)));
});

earningsRouter.get('/payouts', validate({ query: payoutsQuery }), async (request, response) => {
  const { page, limit, status } = query<PayoutsQuery>(request);
  ok(response, await listRecipientPayouts(currentUser(request), { page, limit, status }));
});

earningsRouter.post('/withdraw', requireIdempotency, async (request, response) => {
  const key = request.header('Idempotency-Key')?.trim() ?? '';
  ok(response, await withdrawAvailable(currentUser(request), key), 'Withdrawal requested');
});
