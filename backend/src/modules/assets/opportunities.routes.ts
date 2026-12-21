import { Router } from 'express';
import { Role } from '../auth/auth.types.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { ok } from '../../shared/http.js';
import { opportunitiesQuery, type OpportunitiesQuery } from './assets.schemas.js';
import { findOpportunities } from './opportunities.service.js';

export const opportunitiesRouter = Router();
opportunitiesRouter.use(authenticate, authorize(Role.Technician, Role.CompanyAdmin));

opportunitiesRouter.get('/', validate({ query: opportunitiesQuery }), async (request, response) => {
  ok(response, await findOpportunities(currentUser(request), query<OpportunitiesQuery>(request)));
});
