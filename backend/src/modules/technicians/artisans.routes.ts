import { Router } from 'express';
import { ok } from '../../shared/http.js';
import { authenticate, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import {
  artisanDistanceQuery,
  artisanTypeParams,
  listArtisansQuery,
  projectsQuery,
  type ArtisanDistanceQuery,
  type ArtisanTypeParams,
  type ListArtisansQuery,
  type ProjectsQuery,
} from './technicians.schemas.js';
import { getArtisan, listArtisanProjects, listArtisans } from './artisans.service.js';

export const artisansRouter = Router();

artisansRouter.use(authenticate);

artisansRouter.get('/', validate({ query: listArtisansQuery }), async (request, response) => {
  ok(response, await listArtisans(currentUser(request), query<ListArtisansQuery>(request)));
});

artisansRouter.get('/:type/:id/projects', validate({ params: artisanTypeParams, query: projectsQuery }), async (request, response) => {
  const { type, id } = request.params as ArtisanTypeParams;
  ok(response, await listArtisanProjects(type, id, query<ProjectsQuery>(request)));
});

artisansRouter.get('/:type/:id', validate({ params: artisanTypeParams, query: artisanDistanceQuery }), async (request, response) => {
  const { type, id } = request.params as ArtisanTypeParams;
  const { lat, lng } = query<ArtisanDistanceQuery>(request);
  ok(response, await getArtisan(currentUser(request), type, id, lat, lng));
});
