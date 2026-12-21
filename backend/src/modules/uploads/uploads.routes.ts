import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { fileUrlQuery, presignBody, type FileUrlQuery, type PresignBody } from './uploads.schemas.js';
import { fileUrl, presignUpload } from './uploads.service.js';

export const uploadsRouter = Router();

uploadsRouter.use(authenticate);

uploadsRouter.post('/presign', validate({ body: presignBody }), async (request, response) => {
  ok(response, presignUpload(currentUser(request), request.body as PresignBody));
});

uploadsRouter.get('/url', validate({ query: fileUrlQuery }), async (request, response) => {
  ok(response, fileUrl(currentUser(request), query<FileUrlQuery>(request).key));
});
