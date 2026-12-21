import { Router } from 'express';
import { authenticate, authorize, currentUser } from '../../shared/middlewares/auth.js';
import { requireIdempotency } from '../../shared/middlewares/idempotency.js';
import { query, validate } from '../../shared/middlewares/validate.js';
import { idParams, ok } from '../../shared/http.js';
import { Role } from '../auth/auth.types.js';
import {
  adminJobsQuery,
  assignBody,
  disputeBody,
  evidenceBody,
  jobsQuery,
  resolveBody,
  revisionBody,
  validateBody,
  type AdminJobsQuery,
  type AssignBody,
  type DisputeBody,
  type EvidenceBody,
  type JobsQuery,
  type ResolveBody,
  type RevisionBody,
  type ValidateBody,
} from './jobs.schemas.js';
import {
  adminListJobs,
  assignJob,
  cancelJob,
  getInvoice,
  getJob,
  listJobs,
  openDispute,
  requestRevision,
  resolveDispute,
  startJob,
  startPayment,
  submitEvidence,
  validateJob,
} from './jobs.service.js';

export const jobsRouter = Router();
jobsRouter.use(authenticate);

jobsRouter.get('/', validate({ query: jobsQuery }), async (request, response) => {
  ok(response, await listJobs(currentUser(request), query<JobsQuery>(request)));
});

jobsRouter.get('/admin/list', authorize(Role.Admin), validate({ query: adminJobsQuery }), async (request, response) => {
  ok(response, await adminListJobs(currentUser(request), query<AdminJobsQuery>(request)));
});

jobsRouter.get('/:id', validate({ params: idParams }), async (request, response) => {
  ok(response, await getJob(currentUser(request), String(request.params.id)));
});

jobsRouter.post('/:id/payment', validate({ params: idParams }), requireIdempotency, async (request, response) => {
  ok(response, await startPayment(currentUser(request), String(request.params.id)));
});

jobsRouter.post('/:id/cancel', validate({ params: idParams }), async (request, response) => {
  ok(response, await cancelJob(currentUser(request), String(request.params.id)), 'Job cancelled');
});

jobsRouter.post('/:id/assign', authorize(Role.CompanyAdmin), validate({ params: idParams, body: assignBody }), async (request, response) => {
  ok(response, await assignJob(currentUser(request), String(request.params.id), request.body as AssignBody), 'Employee assigned');
});

jobsRouter.post('/:id/start', validate({ params: idParams }), async (request, response) => {
  ok(response, await startJob(currentUser(request), String(request.params.id)), 'Job started');
});

jobsRouter.post('/:id/evidence', validate({ params: idParams, body: evidenceBody }), async (request, response) => {
  ok(response, await submitEvidence(currentUser(request), String(request.params.id), request.body as EvidenceBody), 'Evidence submitted');
});

jobsRouter.post('/:id/revision', validate({ params: idParams, body: revisionBody }), async (request, response) => {
  const body = request.body as RevisionBody;
  ok(response, await requestRevision(currentUser(request), String(request.params.id), body.text), 'Revision requested');
});

jobsRouter.post('/:id/validate', validate({ params: idParams, body: validateBody }), requireIdempotency, async (request, response) => {
  const body = request.body as ValidateBody;
  ok(response, await validateJob(currentUser(request), String(request.params.id), body.note), 'Job completed');
});

jobsRouter.post('/:id/dispute', validate({ params: idParams, body: disputeBody }), async (request, response) => {
  const body = request.body as DisputeBody;
  ok(response, await openDispute(currentUser(request), String(request.params.id), body.reason), 'Dispute opened');
});

jobsRouter.post('/:id/resolve', authorize(Role.Admin), validate({ params: idParams, body: resolveBody }), requireIdempotency, async (request, response) => {
  const body = request.body as ResolveBody;
  ok(response, await resolveDispute(currentUser(request), String(request.params.id), body.resolution, body.note), 'Dispute resolved');
});

jobsRouter.get('/:id/invoice', validate({ params: idParams }), async (request, response) => {
  ok(response, await getInvoice(currentUser(request), String(request.params.id)));
});
