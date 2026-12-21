import { Router } from 'express';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { idParams, ok, paginationQuery, type PaginationQuery } from '../../shared/http.js';
import { markReadBody, type MarkReadBody } from './notifications.schemas.js';
import { deleteNotification, listNotifications, markNotificationsRead } from './notifications.service.js';

export const notificationsRouter = Router();
notificationsRouter.use(authenticate);

notificationsRouter.get('/', validate({ query: paginationQuery }), async (request, response) => {
  const { page, limit } = query<PaginationQuery>(request);
  ok(response, await listNotifications(currentUser(request).id, { page, limit }));
});

notificationsRouter.post('/read', validate({ body: markReadBody }), async (request, response) => {
  const body = request.body as MarkReadBody;
  ok(response, await markNotificationsRead(currentUser(request).id, body.ids), 'Notifications marked as read');
});

notificationsRouter.delete('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await deleteNotification(currentUser(request).id, String(request.params.id)), 'Notification deleted');
});
