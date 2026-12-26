import compression from 'compression';
import cookieParser from 'cookie-parser';
import cors from 'cors';
import express, { Router } from 'express';
import helmet from 'helmet';
import { pinoHttp } from 'pino-http';
import { env } from './config/env.js';
import { logger } from './config/logger.js';
import { filesRouter } from './infra/storage/files.routes.js';
import { assetsRouter } from './modules/assets/assets.routes.js';
import { companyWorkRouter } from './modules/assets/companyWork.routes.js';
import { opportunitiesRouter } from './modules/assets/opportunities.routes.js';
import { authRouter } from './modules/auth/auth.routes.js';
import { grantsRouter } from './modules/catalog/grants.routes.js';
import { serviceCategoriesRouter } from './modules/catalog/serviceCategories.routes.js';
import { companyConversationsRouter } from './modules/chat/companyConversations.routes.js';
import { conversationsRouter } from './modules/chat/conversations.routes.js';
import { companiesRouter } from './modules/companies/companies.routes.js';
import { companyProfileRouter } from './modules/companies/companyProfile.routes.js';
import { companyVerificationRouter } from './modules/companies/verification.routes.js';
import { costsRouter } from './modules/dashboard/costs.routes.js';
import { dashboardRouter } from './modules/dashboard/dashboard.routes.js';
import { companyEmployeesRouter } from './modules/employees/employees.routes.js';
import { healthRouter } from './modules/health/health.routes.js';
import { companyStatsRouter } from './modules/jobs/companyStats.routes.js';
import { jobsRouter } from './modules/jobs/jobs.routes.js';
import { quotationDecisionRouter } from './modules/jobs/quotationDecision.routes.js';
import { devicesRouter } from './modules/notifications/devices.routes.js';
import { notificationsRouter } from './modules/notifications/notifications.routes.js';
import { connectRouter } from './modules/payments/connect.routes.js';
import { connectReturnRouter } from './modules/payments/connectReturn.routes.js';
import { earningsRouter } from './modules/payments/earnings.routes.js';
import { payoutsRouter } from './modules/payments/payouts.routes.js';
import { stripeWebhookRouter } from './modules/payments/webhook.routes.js';
import { quotationsRouter } from './modules/quotations/quotations.routes.js';
import { reviewsRouter } from './modules/reviews/reviews.routes.js';
import { settingsRouter } from './modules/settings/settings.routes.js';
import { subscriptionsRouter } from './modules/subscriptions/subscriptions.routes.js';
import { artisansRouter } from './modules/technicians/artisans.routes.js';
import { techniciansRouter } from './modules/technicians/technicians.routes.js';
import { uploadsRouter } from './modules/uploads/uploads.routes.js';
import { profileRouter } from './modules/users/profile.routes.js';
import { usersRouter } from './modules/users/users.routes.js';
import { errorHandler, notFoundHandler } from './shared/middlewares/errorHandler.js';
import { globalRateLimit } from './shared/middlewares/rateLimit.js';

export function createApp() {
  const app = express();

  app.set('trust proxy', 1); // behind Nginx / load balancer
  app.disable('x-powered-by');
  app.use(helmet());
  app.use(cors({ origin: env.CORS_ORIGINS, credentials: true }));
  app.use(compression());
  app.use(
    pinoHttp({
      logger,
      autoLogging: { ignore: (request) => request.url?.startsWith('/health') ?? false },
      // Compact access logs: method, path, status, latency, user. Full headers are noise and may leak data.
      serializers: {
        req: (request) => ({ id: request.id, method: request.method, url: request.url }),
        res: (response) => ({ statusCode: response.statusCode }),
      },
      customProps: (request) => ({ userId: (request as express.Request).user?.id }),
    }),
  );

  app.use('/health', healthRouter);

  // Files stored on the VPS disk (public files, signed private files, presigned uploads).
  app.use('/files', filesRouter);

  // Raw body required for signature check: must come before express.json().
  app.use(`${env.API_PREFIX}/webhooks/stripe`, stripeWebhookRouter);

  app.use(express.json({ limit: '1mb' }));
  app.use(cookieParser());
  app.use(globalRateLimit);

  const api = Router();

  // Identity
  api.use('/auth', authRouter);
  api.use('/profile', profileRouter);
  api.use('/users', usersRouter);
  api.use('/technicians', techniciansRouter);
  api.use('/artisans', artisansRouter);
  api.use('/companies', companiesRouter);

  // Company admin dashboard
  api.use('/company/profile', companyProfileRouter);
  api.use('/company/employees', companyEmployeesRouter);
  api.use('/company/verification', companyVerificationRouter);
  api.use('/company/work', companyWorkRouter);
  api.use('/company/conversations', companyConversationsRouter);
  api.use('/company/stats', companyStatsRouter);

  // Catalogue & content
  api.use('/uploads', uploadsRouter);
  api.use('/service-categories', serviceCategoriesRouter);
  api.use('/grants', grantsRouter);
  api.use('/settings', settingsRouter);

  // Marketplace
  api.use('/assets', assetsRouter);
  api.use('/opportunities', opportunitiesRouter);
  api.use('/conversations', conversationsRouter);
  api.use('/quotations', quotationsRouter);
  api.use('/quotations', quotationDecisionRouter);
  api.use('/jobs', jobsRouter);

  // Money
  api.use('/connect/return', connectReturnRouter); // public: before the authenticated /connect router
  api.use('/connect', connectRouter);
  api.use('/earnings', earningsRouter);
  api.use('/payouts', payoutsRouter);
  api.use('/subscriptions', subscriptionsRouter);

  // Engagement & admin analytics
  api.use('/reviews', reviewsRouter);
  api.use('/notifications', notificationsRouter);
  api.use('/devices', devicesRouter);
  api.use('/dashboard', dashboardRouter);
  api.use('/costs', costsRouter);

  app.use(env.API_PREFIX, api);

  app.use(notFoundHandler);
  app.use(errorHandler);

  return app;
}
