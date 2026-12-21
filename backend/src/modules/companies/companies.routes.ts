import { Router } from 'express';
import { created, idParams, ok } from '../../shared/http.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import {
  companyStatusBody,
  createCompanyBody,
  listCompaniesQuery,
  rejectVerificationBody,
  updateCompanyBody,
  type ListCompaniesQuery,
} from './companies.schemas.js';
import {
  approveVerification,
  createCompany,
  deleteCompany,
  getCompany,
  listCompanies,
  rejectVerification,
  setCompanyStatus,
  updateCompany,
} from './companies.service.js';

export const companiesRouter = Router();

companiesRouter.use(authenticate, authorize(Role.Admin));

companiesRouter.get('/', validate({ query: listCompaniesQuery }), async (request, response) => {
  ok(response, await listCompanies(query<ListCompaniesQuery>(request)));
});

companiesRouter.post('/', validate({ body: createCompanyBody }), async (request, response) => {
  created(response, await createCompany(request.body), 'Company created, login details emailed');
});

companiesRouter.get('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await getCompany(String(request.params.id)));
});

companiesRouter.patch('/:id', validate({ params: idParams, body: updateCompanyBody }), async (request, response) => {
  ok(response, await updateCompany(String(request.params.id), request.body), 'Company updated');
});

companiesRouter.patch('/:id/status', validate({ params: idParams, body: companyStatusBody }), async (request, response) => {
  ok(response, await setCompanyStatus(String(request.params.id), request.body.status), 'Company status updated');
});

companiesRouter.delete('/:id', validate({ params: idParams }), async (request, response) => {
  await deleteCompany(String(request.params.id));
  ok(response, null, 'Company deleted');
});

companiesRouter.post('/:id/verification/approve', validate({ params: idParams }), async (request, response) => {
  ok(response, await approveVerification(String(request.params.id), currentUser(request).id), 'Company verification approved');
});

companiesRouter.post(
  '/:id/verification/reject',
  validate({ params: idParams, body: rejectVerificationBody }),
  async (request, response) => {
    ok(
      response,
      await rejectVerification(String(request.params.id), currentUser(request).id, request.body.reason),
      'Company verification rejected',
    );
  },
);
