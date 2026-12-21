import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import { contentBody, contentParams, platformSettingsBody } from './settings.schemas.js';
import { getContent, getSettings, saveContent, updateSettings } from './settings.service.js';

export const settingsRouter = Router();

type ContentKind = 'terms' | 'privacy' | 'about';

settingsRouter.get('/content/:type', validate({ params: contentParams }), async (request, response) => {
  ok(response, await getContent(request.params.type as ContentKind));
});

settingsRouter.put(
  '/content/:type',
  authenticate,
  authorize(Role.Admin),
  validate({ params: contentParams, body: contentBody }),
  async (request, response) => {
    ok(response, await saveContent(request.params.type as ContentKind, request.body.content, currentUser(request).id), 'Content updated');
  },
);

settingsRouter.get('/platform', authenticate, authorize(Role.Admin), async (_request, response) => {
  ok(response, await getSettings());
});

settingsRouter.patch(
  '/platform',
  authenticate,
  authorize(Role.Admin),
  validate({ body: platformSettingsBody }),
  async (request, response) => {
    ok(response, await updateSettings(request.body), 'Settings updated');
  },
);
