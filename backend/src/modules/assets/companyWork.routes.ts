import { Router } from 'express';
import { Role } from '../auth/auth.types.js';
import { authenticate, authorize, currentCompanyId, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { created, ok } from '../../shared/http.js';
import { openAssetConversation } from '../chat/chat.service.js';
import { assetIdParams, opportunitiesQuery, type OpportunitiesQuery } from './assets.schemas.js';
import { findOpportunities } from './opportunities.service.js';

/** Company dashboard → "Available work": open assets in the company's dispatch zone. */
export const companyWorkRouter = Router();
companyWorkRouter.use(authenticate, authorize(Role.CompanyAdmin));

companyWorkRouter.get('/', validate({ query: opportunitiesQuery }), async (request, response) => {
  currentCompanyId(request);
  ok(response, await findOpportunities(currentUser(request), query<OpportunitiesQuery>(request)));
});

companyWorkRouter.post('/:assetId/conversation', validate({ params: assetIdParams }), async (request, response) => {
  currentCompanyId(request);
  const result = await openAssetConversation(currentUser(request), String(request.params.assetId));
  if (result.created) created(response, result.conversation);
  else ok(response, result.conversation);
});
