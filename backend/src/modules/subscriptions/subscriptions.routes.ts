import { Router } from 'express';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { created, idParams, ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import {
  checkoutBody,
  checkoutSessionBody,
  createPackageBody,
  listSubscribersQuery,
  portalBody,
  settingsBody,
  updatePackageBody,
  type CheckoutBody,
  type CheckoutSessionBody,
  type CreatePackageBody,
  type ListSubscribersQuery,
  type PortalBody,
  type SettingsBody,
  type UpdatePackageBody,
} from './subscriptions.schemas.js';
import {
  billingPortal,
  cancelMySubscription,
  createPackage,
  deactivatePackage,
  listPackages,
  listSubscribers,
  getSubscriber,
  mySubscription,
  startCheckout,
  startCheckoutSession,
  subscriptionSettings,
  updatePackage,
  updateSubscriptionSettings,
} from './subscriptions.service.js';

/** Roles that can hold a subscription. */
export const subscriberRoles = [Role.Customer, Role.Technician, Role.CompanyAdmin] as const;

export const subscriptionsRouter = Router();
subscriptionsRouter.use(authenticate);

subscriptionsRouter.get('/packages', async (request, response) => {
  ok(response, await listPackages(currentUser(request)));
});

subscriptionsRouter.post('/packages', authorize(Role.Admin), validate({ body: createPackageBody }), async (request, response) => {
  created(response, await createPackage(request.body as CreatePackageBody));
});

subscriptionsRouter.patch('/packages/:id', authorize(Role.Admin), validate({ body: updatePackageBody }), async (request, response) => {
  ok(response, await updatePackage(String(request.params.id), request.body as UpdatePackageBody), 'Package updated');
});

subscriptionsRouter.delete('/packages/:id', authorize(Role.Admin), async (request, response) => {
  ok(response, await deactivatePackage(String(request.params.id)), 'Package deactivated');
});

/** Admin: who is subscribed to what (customers, technicians, companies). */
subscriptionsRouter.get('/subscribers', authorize(Role.Admin), validate({ query: listSubscribersQuery }), async (request, response) => {
  ok(response, await listSubscribers(query<ListSubscribersQuery>(request)));
});

subscriptionsRouter.get('/subscribers/:id', authorize(Role.Admin), validate({ params: idParams }), async (request, response) => {
  ok(response, await getSubscriber(String(request.params.id)));
});

subscriptionsRouter.get('/settings', async (_request, response) => {
  ok(response, await subscriptionSettings());
});

subscriptionsRouter.patch('/settings', authorize(Role.Admin), validate({ body: settingsBody }), async (request, response) => {
  const body = request.body as SettingsBody;
  ok(response, await updateSubscriptionSettings(body.enabled), 'Settings updated');
});

subscriptionsRouter.get('/me', authorize(...subscriberRoles), async (request, response) => {
  ok(response, await mySubscription(currentUser(request)));
});

subscriptionsRouter.post('/checkout', authorize(...subscriberRoles), validate({ body: checkoutBody }), async (request, response) => {
  const body = request.body as CheckoutBody;
  ok(response, await startCheckout(currentUser(request), body.packageId));
});

subscriptionsRouter.post('/checkout-session', authorize(...subscriberRoles), validate({ body: checkoutSessionBody }), async (request, response) => {
  ok(response, await startCheckoutSession(currentUser(request), request.body as CheckoutSessionBody));
});

subscriptionsRouter.post('/cancel', authorize(...subscriberRoles), async (request, response) => {
  ok(response, await cancelMySubscription(currentUser(request)), 'Subscription will end at the end of the period');
});

subscriptionsRouter.post('/portal', authorize(...subscriberRoles), validate({ body: portalBody }), async (request, response) => {
  const body = request.body as PortalBody;
  ok(response, await billingPortal(currentUser(request), body.returnUrl));
});
