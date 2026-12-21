import { Router } from 'express';
import { created, idParams, ok } from '../../shared/http.js';
import { authenticate, authorize, optionalAuth } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { createCategoryBody, listCategoriesQuery, updateCategoryBody } from './catalog.schemas.js';
import { createCategory, deleteCategory, listCategories, updateCategory } from './serviceCategories.service.js';

export const serviceCategoriesRouter = Router();

serviceCategoriesRouter.get('/', optionalAuth, validate({ query: listCategoriesQuery }), async (request, response) => {
  const { includeInactive } = query<{ includeInactive: boolean }>(request);
  ok(response, await listCategories(includeInactive && request.user?.role === Role.Admin));
});

serviceCategoriesRouter.post(
  '/',
  authenticate,
  authorize(Role.Admin),
  validate({ body: createCategoryBody }),
  async (request, response) => {
    created(response, await createCategory(request.body));
  },
);

serviceCategoriesRouter.patch(
  '/:id',
  authenticate,
  authorize(Role.Admin),
  validate({ params: idParams, body: updateCategoryBody }),
  async (request, response) => {
    ok(response, await updateCategory(String(request.params.id), request.body), 'Category updated');
  },
);

serviceCategoriesRouter.delete(
  '/:id',
  authenticate,
  authorize(Role.Admin),
  validate({ params: idParams }),
  async (request, response) => {
    await deleteCategory(String(request.params.id));
    ok(response, null, 'Category deleted');
  },
);
