import { Router } from 'express';
import { authenticate, authorize } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { idParams, ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import { payoutsQuery, type PayoutsQuery } from './payments.schemas.js';
import { listAllPayouts, retryPayout } from './payout.service.js';

export const payoutsRouter = Router();
payoutsRouter.use(authenticate, authorize(Role.Admin));

payoutsRouter.get('/', validate({ query: payoutsQuery }), async (request, response) => {
  const { page, limit, status, search } = query<PayoutsQuery>(request);
  ok(response, await listAllPayouts({ page, limit, status, search }));
});

payoutsRouter.post('/:id/retry', validate({ params: idParams }), async (request, response) => {
  ok(response, await retryPayout(String(request.params.id)), 'Payout re-queued');
});
