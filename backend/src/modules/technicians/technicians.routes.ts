import { Router } from 'express';
import { created, idParams, ok, paginationQuery, type PaginationQuery } from '../../shared/http.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import {
  categoriesBody,
  listTechniciansQuery,
  operationsBody,
  rejectBody,
  serviceBody,
  serviceParams,
  updateServiceBody,
  verificationBody,
  type CategoriesBody,
  type ListTechniciansQuery,
  type OperationsBody,
  type RejectBody,
  type ServiceBody,
  type UpdateServiceBody,
  type VerificationBody,
} from './technicians.schemas.js';
import * as technicians from './technicians.service.js';

export const techniciansRouter = Router();

techniciansRouter.use(authenticate);

const admin = authorize(Role.Admin);
const technician = authorize(Role.Technician);

// ---- technician self-service (before /:id)

techniciansRouter.get('/me', technician, async (request, response) => {
  ok(response, await technicians.getMe(currentUser(request).id));
});

techniciansRouter.patch('/me/operations', technician, validate({ body: operationsBody }), async (request, response) => {
  ok(response, await technicians.updateOperations(currentUser(request).id, request.body as OperationsBody), 'Operations updated');
});

techniciansRouter.put('/me/categories', technician, validate({ body: categoriesBody }), async (request, response) => {
  ok(response, await technicians.setCategories(currentUser(request).id, request.body as CategoriesBody), 'Categories updated');
});

techniciansRouter.patch('/me/categories', technician, validate({ body: categoriesBody }), async (request, response) => {
  ok(response, await technicians.setCategories(currentUser(request).id, request.body as CategoriesBody), 'Categories updated');
});

techniciansRouter.post('/me/services', technician, validate({ body: serviceBody }), async (request, response) => {
  created(response, await technicians.addService(currentUser(request).id, request.body as ServiceBody), 'Service added');
});

techniciansRouter.patch(
  '/me/services/:serviceId',
  technician,
  validate({ params: serviceParams, body: updateServiceBody }),
  async (request, response) => {
    ok(
      response,
      await technicians.updateService(currentUser(request).id, String(request.params.serviceId), request.body as UpdateServiceBody),
      'Service updated',
    );
  },
);

techniciansRouter.delete('/me/services/:serviceId', technician, validate({ params: serviceParams }), async (request, response) => {
  ok(response, await technicians.removeService(currentUser(request).id, String(request.params.serviceId)), 'Service removed');
});

techniciansRouter.patch('/me/verification', technician, validate({ body: verificationBody }), async (request, response) => {
  ok(response, await technicians.updateVerification(currentUser(request), request.body as VerificationBody), 'Verification updated');
});

// ---- admin approval queue

techniciansRouter.get('/applications', admin, validate({ query: paginationQuery }), async (request, response) => {
  ok(response, await technicians.listApplications(query<PaginationQuery>(request)));
});

techniciansRouter.post('/applications/:id/approve', admin, validate({ params: idParams }), async (request, response) => {
  ok(response, await technicians.approveApplication(currentUser(request), String(request.params.id)), 'Technician approved');
});

techniciansRouter.post('/applications/:id/reject', admin, validate({ params: idParams, body: rejectBody }), async (request, response) => {
  const { reason } = request.body as RejectBody;
  ok(response, await technicians.rejectApplication(currentUser(request), String(request.params.id), reason), 'Technician rejected');
});

// ---- admin directory

techniciansRouter.get('/', admin, validate({ query: listTechniciansQuery }), async (request, response) => {
  ok(response, await technicians.listTechnicians(query<ListTechniciansQuery>(request)));
});

techniciansRouter.get('/:id', admin, validate({ params: idParams }), async (request, response) => {
  ok(response, await technicians.getTechnician(String(request.params.id)));
});
