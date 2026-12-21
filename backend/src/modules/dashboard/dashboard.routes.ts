import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, authorize } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { revenueQuery, type RevenueQuery } from './dashboard.schemas.js';
import { getDashboardStats, getRevenueSeries } from './dashboard.service.js';

export const dashboardRouter = Router();

dashboardRouter.use(authenticate, authorize(Role.Admin));

dashboardRouter.get('/stats', async (_request, response) => {
  ok(response, await getDashboardStats());
});

dashboardRouter.get('/revenue', validate({ query: revenueQuery }), async (request, response) => {
  ok(response, await getRevenueSeries(query<RevenueQuery>(request).period));
});
