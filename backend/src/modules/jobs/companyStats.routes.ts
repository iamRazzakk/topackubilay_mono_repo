import { Router } from 'express';
import { authenticate, authorize, currentCompanyId } from '../../shared/middlewares/auth.js';
import { ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import { companyStats } from './companyStats.service.js';

export const companyStatsRouter = Router();
companyStatsRouter.use(authenticate, authorize(Role.CompanyAdmin));

companyStatsRouter.get('/', async (request, response) => {
  ok(response, await companyStats(currentCompanyId(request)));
});
