import { Router } from 'express';
import { created, idParams, ok } from '../../shared/http.js';
import { authenticate, authorize } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { createGrantBody, listGrantsQuery, updateGrantBody, type ListGrantsQuery } from './catalog.schemas.js';
import { createGrant, deleteGrant, listGrants, updateGrant } from './grants.service.js';

export const grantsRouter = Router();

grantsRouter.use(authenticate);

grantsRouter.get('/', validate({ query: listGrantsQuery }), async (request, response) => {
  ok(response, await listGrants(query<ListGrantsQuery>(request)));
});

grantsRouter.post('/', authorize(Role.Admin), validate({ body: createGrantBody }), async (request, response) => {
  created(response, await createGrant(request.body));
});

grantsRouter.patch('/:id', authorize(Role.Admin), validate({ params: idParams, body: updateGrantBody }), async (request, response) => {
  ok(response, await updateGrant(String(request.params.id), request.body), 'Grant updated');
});

grantsRouter.delete('/:id', authorize(Role.Admin), validate({ params: idParams }), async (request, response) => {
  await deleteGrant(String(request.params.id));
  ok(response, null, 'Grant deleted');
});
