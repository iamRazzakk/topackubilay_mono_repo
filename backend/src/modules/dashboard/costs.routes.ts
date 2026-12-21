import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, authorize } from '../../shared/middlewares/auth.js';
import { validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { getCostSummary, saveCostSummary } from './costs.service.js';
import { costsBody } from './dashboard.schemas.js';

export const costsRouter = Router();

costsRouter.use(authenticate, authorize(Role.Admin));

costsRouter.get('/summary', async (_request, response) => {
  ok(response, await getCostSummary());
});

costsRouter.put('/summary', validate({ body: costsBody }), async (request, response) => {
  ok(response, await saveCostSummary(request.body), 'Costs updated');
});
