import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, authorize, currentCompanyId } from '../../shared/middlewares/auth.js';
import { validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { updateCompanyProfileBody } from './companies.schemas.js';
import { getCompanyProfile, updateCompanyProfile } from './companyProfile.service.js';

export const companyProfileRouter = Router();

companyProfileRouter.use(authenticate, authorize(Role.CompanyAdmin));

companyProfileRouter.get('/', async (request, response) => {
  ok(response, await getCompanyProfile(currentCompanyId(request)));
});

companyProfileRouter.patch('/', validate({ body: updateCompanyProfileBody }), async (request, response) => {
  ok(response, await updateCompanyProfile(currentCompanyId(request), request.body), 'Company profile updated');
});
