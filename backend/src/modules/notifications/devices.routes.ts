import { Router } from 'express';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { validate } from '../../shared/middlewares/validate.js';
import { created, ok } from '../../shared/http.js';
import { deviceTokenParams, registerDeviceBody, type RegisterDeviceBody } from './notifications.schemas.js';
import { registerDevice, removeDevice } from './notifications.service.js';

export const devicesRouter = Router();
devicesRouter.use(authenticate);

devicesRouter.post('/', validate({ body: registerDeviceBody }), async (request, response) => {
  const body = request.body as RegisterDeviceBody;
  const result = await registerDevice(currentUser(request).id, body.token, body.platform);
  if (result.created) created(response, result.device);
  else ok(response, result.device, 'Device updated');
});

devicesRouter.delete('/:token', validate({ params: deviceTokenParams }), async (request, response) => {
  ok(response, await removeDevice(currentUser(request).id, String(request.params.token)), 'Device removed');
});
