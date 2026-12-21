import { Router } from 'express';
import { created, idParams, ok } from '../../shared/http.js';
import { authenticate, authorize, currentCompanyId } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import {
  createEmployeeBody,
  employeeStatusBody,
  listEmployeesQuery,
  updateEmployeeBody,
  type CreateEmployeeBody,
  type EmployeeStatusBody,
  type ListEmployeesQuery,
  type UpdateEmployeeBody,
} from './employees.schemas.js';
import * as employees from './employees.service.js';

export const companyEmployeesRouter = Router();

companyEmployeesRouter.use(authenticate, authorize(Role.CompanyAdmin));

companyEmployeesRouter.get('/', validate({ query: listEmployeesQuery }), async (request, response) => {
  ok(response, await employees.listEmployees(currentCompanyId(request), query<ListEmployeesQuery>(request)));
});

companyEmployeesRouter.get('/options', async (request, response) => {
  ok(response, await employees.employeeOptions(currentCompanyId(request)));
});

companyEmployeesRouter.post('/', validate({ body: createEmployeeBody }), async (request, response) => {
  created(response, await employees.createEmployee(currentCompanyId(request), request.body as CreateEmployeeBody), 'Employee created');
});

companyEmployeesRouter.patch('/:id', validate({ params: idParams, body: updateEmployeeBody }), async (request, response) => {
  ok(
    response,
    await employees.updateEmployee(currentCompanyId(request), String(request.params.id), request.body as UpdateEmployeeBody),
    'Employee updated',
  );
});

companyEmployeesRouter.patch('/:id/status', validate({ params: idParams, body: employeeStatusBody }), async (request, response) => {
  const { status } = request.body as EmployeeStatusBody;
  ok(response, await employees.setEmployeeStatus(currentCompanyId(request), String(request.params.id), status), 'Status updated');
});

companyEmployeesRouter.delete('/:id', validate({ params: idParams }), async (request, response) => {
  await employees.deleteEmployee(currentCompanyId(request), String(request.params.id));
  ok(response, null, 'Employee deleted');
});
