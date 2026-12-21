import { Router } from 'express';
import { idParams, ok } from '../../shared/http.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { listUsersQuery, userStatusBody, type ListUsersQuery, type UserStatusBody } from './users.schemas.js';
import { getUser, listUsers, setUserStatus, softDeleteUser } from './users.service.js';

export const usersRouter = Router();

usersRouter.use(authenticate, authorize(Role.Admin));

usersRouter.get('/', validate({ query: listUsersQuery }), async (request, response) => {
  ok(response, await listUsers(query<ListUsersQuery>(request)));
});

usersRouter.get('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await getUser(String(request.params.id)));
});

usersRouter.patch('/:id/status', validate({ params: idParams, body: userStatusBody }), async (request, response) => {
  const { status } = request.body as UserStatusBody;
  ok(response, await setUserStatus(currentUser(request), String(request.params.id), status), 'Status updated');
});

usersRouter.delete('/:id', validate({ params: idParams }), async (request, response) => {
  await softDeleteUser(currentUser(request), String(request.params.id));
  ok(response, null, 'User deleted');
});
