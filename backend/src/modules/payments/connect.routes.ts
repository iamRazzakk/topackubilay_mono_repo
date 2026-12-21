import { Router } from 'express';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import { connectStatus, createDashboardLink, createOnboardingLink } from './connect.service.js';

export const connectRouter = Router();
connectRouter.use(authenticate, authorize(Role.Technician, Role.CompanyAdmin));

connectRouter.post('/onboarding-link', async (request, response) => {
  ok(response, await createOnboardingLink(currentUser(request)));
});

connectRouter.get('/status', async (request, response) => {
  ok(response, await connectStatus(currentUser(request)));
});

connectRouter.post('/dashboard-link', async (request, response) => {
  ok(response, await createDashboardLink(currentUser(request)));
});
