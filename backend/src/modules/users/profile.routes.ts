import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { validate } from '../../shared/middlewares/validate.js';
import { updateProfileBody, type UpdateProfileBody } from './users.schemas.js';
import { deleteOwnAccount, getProfile, updateProfile } from './users.service.js';

export const profileRouter = Router();

profileRouter.use(authenticate);

profileRouter.get('/', async (request, response) => {
  ok(response, await getProfile(currentUser(request)));
});

profileRouter.patch('/', validate({ body: updateProfileBody }), async (request, response) => {
  ok(response, await updateProfile(currentUser(request), request.body as UpdateProfileBody), 'Profile updated');
});

profileRouter.delete('/', async (request, response) => {
  await deleteOwnAccount(currentUser(request));
  ok(response, null, 'Account deleted');
});
