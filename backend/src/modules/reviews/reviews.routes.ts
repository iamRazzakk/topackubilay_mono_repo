import { Router } from 'express';
import { created, idParams, ok } from '../../shared/http.js';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { Role } from '../auth/auth.types.js';
import {
  appealsQuery,
  createAppealBody,
  createReviewBody,
  pageQuery,
  resolveAppealBody,
  targetReviewsQuery,
  type AppealsQuery,
  type PageQuery,
  type TargetReviewsQuery,
} from './reviews.schemas.js';
import {
  createAppeal,
  createReview,
  listAppeals,
  listMyAppeals,
  listMyReviews,
  listTargetReviews,
  resolveAppeal,
} from './reviews.service.js';

export const reviewsRouter = Router();

reviewsRouter.use(authenticate);

reviewsRouter.get('/me', validate({ query: pageQuery }), async (request, response) => {
  ok(response, await listMyReviews(currentUser(request), query<PageQuery>(request)));
});

reviewsRouter.get('/appeals/me', validate({ query: pageQuery }), async (request, response) => {
  ok(response, await listMyAppeals(currentUser(request), query<PageQuery>(request)));
});

reviewsRouter.get('/appeals', authorize(Role.Admin), validate({ query: appealsQuery }), async (request, response) => {
  ok(response, await listAppeals(query<AppealsQuery>(request)));
});

reviewsRouter.post(
  '/appeals/:id/resolve',
  authorize(Role.Admin),
  validate({ params: idParams, body: resolveAppealBody }),
  async (request, response) => {
    ok(response, await resolveAppeal(currentUser(request).id, String(request.params.id), request.body.decision), 'Appeal resolved');
  },
);

reviewsRouter.get('/', validate({ query: targetReviewsQuery }), async (request, response) => {
  ok(response, await listTargetReviews(query<TargetReviewsQuery>(request)));
});

reviewsRouter.post(
  '/',
  authorize(Role.Customer, Role.Technician, Role.CompanyAdmin),
  validate({ body: createReviewBody }),
  async (request, response) => {
    created(response, await createReview(currentUser(request), request.body));
  },
);

reviewsRouter.post(
  '/:id/appeal',
  authorize(Role.Customer, Role.Technician, Role.CompanyAdmin),
  validate({ params: idParams, body: createAppealBody }),
  async (request, response) => {
    created(response, await createAppeal(currentUser(request), String(request.params.id), request.body));
  },
);
