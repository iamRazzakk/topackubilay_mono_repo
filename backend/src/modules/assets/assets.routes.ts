import { Router } from 'express';
import { Role } from '../auth/auth.types.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { created, idParams, ok } from '../../shared/http.js';
import { createAssetBody, listAssetsQuery, updateAssetBody, type CreateAssetBody, type ListAssetsQuery, type UpdateAssetBody } from './assets.schemas.js';
import { assetOffers, createAsset, deleteAsset, getAsset, listAssets, updateAsset } from './assets.service.js';

export const assetsRouter = Router();
assetsRouter.use(authenticate, authorize(Role.Customer));

assetsRouter.get('/', validate({ query: listAssetsQuery }), async (request, response) => {
  ok(response, await listAssets(currentUser(request).id, query<ListAssetsQuery>(request)));
});

assetsRouter.post('/', validate({ body: createAssetBody }), async (request, response) => {
  created(response, await createAsset(currentUser(request).id, request.body as CreateAssetBody));
});

assetsRouter.get('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await getAsset(currentUser(request).id, String(request.params.id)));
});

assetsRouter.patch('/:id', validate({ params: idParams, body: updateAssetBody }), async (request, response) => {
  ok(response, await updateAsset(currentUser(request).id, String(request.params.id), request.body as UpdateAssetBody), 'Asset updated');
});

assetsRouter.delete('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await deleteAsset(currentUser(request).id, String(request.params.id)), 'Asset deleted');
});

assetsRouter.get('/:id/offers', validate({ params: idParams }), async (request, response) => {
  ok(response, await assetOffers(currentUser(request).id, String(request.params.id)));
});
