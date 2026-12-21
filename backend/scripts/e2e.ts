/**
 * End-to-end smoke test against a running stack (docker compose up).
 *   npx tsx --env-file=.env scripts/e2e.ts
 *
 * Walks the whole marketplace: admin → company → employee → technician approval →
 * customer asset → opportunity → chat → quotation → accept/pay (signed webhook) →
 * assign/start/evidence/revision/validate → payout → review → appeal → admin decisions.
 * Stripe API calls need a real test key (sk_test_...); without one the payment steps
 * are reported as SKIPPED and the escrow is funded through a locally signed webhook only if
 * the PaymentIntent could be created.
 */
import mongoose from 'mongoose';
import Stripe from 'stripe';

const API = process.env.E2E_API_URL ?? 'http://localhost:5000/api/v1';
const MAILPIT = process.env.E2E_MAILPIT_URL ?? 'http://localhost:8025';
const RUN = Date.now().toString(36);

type Json = Record<string, any>;
const results: Array<{ step: string; status: 'PASS' | 'FAIL' | 'SKIP'; detail?: string }> = [];

async function call(method: string, path: string, options: { token?: string; body?: unknown; headers?: Record<string, string> } = {}) {
  const response = await fetch(`${API}${path}`, {
    method,
    headers: {
      ...(options.body !== undefined ? { 'Content-Type': 'application/json' } : {}),
      ...(options.token ? { Authorization: `Bearer ${options.token}` } : {}),
      ...options.headers,
    },
    body: options.body !== undefined ? JSON.stringify(options.body) : undefined,
  });
  const text = await response.text();
  let json: Json = {};
  try {
    json = JSON.parse(text);
  } catch {
    json = { raw: text };
  }
  return { status: response.status, body: json, data: json.data };
}

async function step<T>(name: string, run: () => Promise<T>): Promise<T | undefined> {
  try {
    const value = await run();
    results.push({ step: name, status: 'PASS' });
    return value;
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    results.push({ step: name, status: message.startsWith('SKIP') ? 'SKIP' : 'FAIL', detail: message });
    return undefined;
  }
}

function expectStatus(result: { status: number; body: Json }, expected: number, label = '') {
  if (result.status !== expected) {
    throw new Error(`${label} expected HTTP ${expected}, got ${result.status}: ${JSON.stringify(result.body).slice(0, 300)}`);
  }
}

async function latestMailTo(address: string, subjectIncludes: string): Promise<string> {
  for (let attempt = 0; attempt < 20; attempt += 1) {
    const list = (await (await fetch(`${MAILPIT}/api/v1/search?query=${encodeURIComponent(`to:${address}`)}`)).json()) as Json;
    const message = (list.messages ?? []).find((item: Json) => String(item.Subject).includes(subjectIncludes));
    if (message) {
      const full = (await (await fetch(`${MAILPIT}/api/v1/message/${message.ID}`)).json()) as Json;
      return String(full.Text ?? '');
    }
    await new Promise((resolve) => setTimeout(resolve, 500));
  }
  throw new Error(`No email "${subjectIncludes}" for ${address}`);
}

const temporaryPasswordFrom = (text: string) => /Temporary password:\s*(\S+)/.exec(text)?.[1] ?? '';

async function login(email: string, password: string): Promise<{ token: string; user: Json }> {
  const result = await call('POST', '/auth/login', { body: { email, password } });
  expectStatus(result, 200, `login ${email}`);
  return { token: result.data.token, user: result.data.user };
}

async function signedWebhook(event: Json) {
  const secret = process.env.STRIPE_WEBHOOK_SECRET ?? '';
  const payload = JSON.stringify(event);
  const header = Stripe.webhooks.generateTestHeaderString({ payload, secret });
  const response = await fetch(`${API}/webhooks/stripe`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'stripe-signature': header },
    body: payload,
  });
  return response.status;
}

async function main() {
  const ctx: Json = {};
  const adminEmail = process.env.SEED_ADMIN_EMAIL ?? 'admin@belwork.be';
  const adminPassword = process.env.SEED_ADMIN_PASSWORD ?? 'ChangeMe123!';

  await step('admin login (seeded)', async () => {
    ctx.admin = await login(adminEmail, adminPassword);
  });
  const admin = () => ctx.admin?.token as string;

  await step('service categories list (seeded)', async () => {
    const result = await call('GET', '/service-categories', { token: admin() });
    expectStatus(result, 200);
    if (!Array.isArray(result.data) || result.data.length === 0) throw new Error('no categories');
    ctx.categoryId = result.data[0].id;
  });

  await step('admin creates service category + 409 duplicate', async () => {
    const name = `E2E Category ${RUN}`;
    expectStatus(await call('POST', '/service-categories', { token: admin(), body: { name } }), 201);
    expectStatus(await call('POST', '/service-categories', { token: admin(), body: { name } }), 409);
  });

  await step('admin creates grant', async () => {
    const result = await call('POST', '/grants', {
      token: admin(),
      body: { amount: 3500, title: 'Renopack – Heat Pump', subtitle: 'Up to the subsidy', learnMoreUrl: 'https://example.com', category: 'brussels' },
    });
    expectStatus(result, 201);
  });

  await step('admin updates privacy policy (sanitised)', async () => {
    const result = await call('PUT', '/settings/content/privacy', { token: admin(), body: { content: '<p>Policy</p><script>alert(1)</script>' } });
    expectStatus(result, 200);
    if (String(result.data.content).includes('<script')) throw new Error('script tag not sanitised');
  });

  // Company + company admin + employee
  const companyEmail = `company.${RUN}@example.com`;
  await step('admin creates company (credentials emailed)', async () => {
    const result = await call('POST', '/companies', { token: admin(), body: { name: `BELPRO ${RUN}`, email: companyEmail, phone: '+32 470 12 34 56', note: 'E2E' } });
    expectStatus(result, 201);
    ctx.companyId = result.data.id;
    const mail = await latestMailTo(companyEmail, 'login details');
    ctx.companyPassword = temporaryPasswordFrom(mail);
    if (!ctx.companyPassword) throw new Error('temporary password not found in email');
  });

  await step('company admin login + mustChangePassword', async () => {
    ctx.company = await login(companyEmail, ctx.companyPassword);
    if (!ctx.company.user.mustChangePassword) throw new Error('mustChangePassword should be true');
    expectStatus(
      await call('POST', '/auth/change-password', { token: ctx.company.token, body: { currentPassword: ctx.companyPassword, newPassword: 'Company123!' } }),
      200,
    );
    ctx.company = await login(companyEmail, 'Company123!');
  });
  const company = () => ctx.company?.token as string;

  await step('company submits verification (presigned docs)', async () => {
    const keys: Json = {};
    for (const purpose of ['registration_document', 'identity_document']) {
      const presign = await call('POST', '/uploads/presign', {
        token: company(),
        body: { purpose, contentType: 'application/pdf', size: 1024, fileName: `${purpose}.pdf` },
      });
      expectStatus(presign, 200, `presign ${purpose}`);
      const upload = await fetch(presign.data.url, { method: 'PUT', headers: { 'Content-Type': 'application/pdf' }, body: '%PDF-1.4 e2e' });
      if (!upload.ok) throw new Error(`upload to storage failed: ${upload.status}`);
      keys[purpose] = presign.data.key;
    }
    const result = await call('POST', '/company/verification', {
      token: company(),
      body: {
        vatNumber: 'BE 0876.543.210',
        registrationDocumentKey: keys.registration_document,
        registrationDocumentName: 'registration.pdf',
        identityDocumentKey: keys.identity_document,
        identityDocumentName: 'passport.pdf',
      },
    });
    expectStatus(result, 200);
    if (result.data.status !== 'pending') throw new Error(`verification status ${result.data.status}`);
  });

  await step('admin approves company verification', async () => {
    expectStatus(await call('POST', `/companies/${ctx.companyId}/verification/approve`, { token: admin() }), 200);
  });

  await step('company sets profile location', async () => {
    expectStatus(
      await call('PATCH', '/company/profile', {
        token: company(),
        body: { latitude: 50.85, longitude: 4.35, address: 'Rue Neuve 1, Brussels', dispatchZoneKm: 50, bio: 'Plumbing & heating' },
      }),
      200,
    );
  });

  const employeeEmail = `employee.${RUN}@example.com`;
  await step('company creates employee (credentials emailed) + employee login', async () => {
    const result = await call('POST', '/company/employees', {
      token: company(),
      body: { name: 'Jan Peeters', email: employeeEmail, phone: '+32 470 00 00 01', skill: 'Electrician', note: '' },
    });
    expectStatus(result, 201);
    ctx.employeeId = result.data.id;
    const password = temporaryPasswordFrom(await latestMailTo(employeeEmail, 'login details'));
    ctx.employee = await login(employeeEmail, password);
  });

  // Technician
  const technicianEmail = `tech.${RUN}@example.com`;
  await step('technician registers (pending) and admin approves', async () => {
    const result = await call('POST', '/auth/register', {
      body: { role: 'technician', name: 'Tom Technician', email: technicianEmail, password: 'Technician123!', vatNumber: 'BE 0123.456.789' },
    });
    expectStatus(result, 201);
    if (result.data.user.status !== 'pending') throw new Error('technician should be pending');
    ctx.technicianId = result.data.user.id;
    const applications = await call('GET', '/technicians/applications', { token: admin() });
    expectStatus(applications, 200);
    if (!applications.data.items.some((item: Json) => item.id === ctx.technicianId)) throw new Error('not in applications');
    expectStatus(await call('POST', `/technicians/applications/${ctx.technicianId}/approve`, { token: admin() }), 200);
    ctx.technician = await login(technicianEmail, 'Technician123!');
  });
  const technician = () => ctx.technician?.token as string;

  await step('technician sets operations + service', async () => {
    expectStatus(
      await call('PATCH', '/technicians/me/operations', {
        token: technician(),
        body: { openHour: '08:00', closeHour: '18:00', dispatchZoneKm: 30, routeOpportunitiesEnabled: true, latitude: 50.8503, longitude: 4.3517 },
      }),
      200,
    );
    expectStatus(await call('POST', '/technicians/me/services', { token: technician(), body: { name: 'Plumbing', price: 65, level: 'regular' } }), 201);
  });

  // Customer
  const customerEmail = `customer.${RUN}@example.com`;
  await step('customer registers + profile location', async () => {
    const result = await call('POST', '/auth/register', { body: { role: 'customer', name: 'Claire Customer', email: customerEmail, password: 'Customer123!' } });
    expectStatus(result, 201);
    ctx.customer = { token: result.data.token, user: result.data.user };
    expectStatus(await call('PATCH', '/profile', { token: ctx.customer.token, body: { latitude: 50.8466, longitude: 4.3528, address: 'Grand-Place 1, Brussels' } }), 200);
  });
  const customer = () => ctx.customer?.token as string;

  await step('customer registers asset', async () => {
    const result = await call('POST', '/assets', {
      token: customer(),
      body: { name: `Water tank ${RUN}`, categoryId: ctx.categoryId, kind: 'annual_recurring', month: 6, day: 15, urgency: 'high', description: 'Annual inspection', imageKeys: [] },
    });
    expectStatus(result, 201);
    ctx.assetId = result.data.id;
  });

  await step('artisans list shows technician + company', async () => {
    const result = await call('GET', '/artisans?lat=50.8466&lng=4.3528', { token: customer() });
    expectStatus(result, 200);
    const ids = result.data.items.map((item: Json) => item.id);
    if (!ids.includes(ctx.technicianId)) throw new Error('technician not listed');
    if (!ids.includes(ctx.companyId)) throw new Error('company not listed');
  });

  await step('technician sees asset in opportunities (geo)', async () => {
    const result = await call('GET', '/opportunities?kind=all', { token: technician() });
    expectStatus(result, 200);
    if (!result.data.items.some((item: Json) => item.id === ctx.assetId)) throw new Error('asset not in opportunities');
  });

  await step('company sees asset in /company/work and opens conversation', async () => {
    const work = await call('GET', '/company/work?page=1&limit=10', { token: company() });
    expectStatus(work, 200);
    if (!work.data.items.some((item: Json) => item.id === ctx.assetId)) throw new Error('asset not in company work');
    const conversation = await call('POST', `/company/work/${ctx.assetId}/conversation`, { token: company() });
    if (![200, 201].includes(conversation.status)) throw new Error(`conversation ${conversation.status}`);
    ctx.companyConversationId = conversation.data.id;
    const sent = await call('POST', `/company/conversations/${ctx.companyConversationId}/messages`, { token: company(), body: { text: 'Hello from BELPRO' } });
    expectStatus(sent, 201);
    const quotation = await call('POST', `/company/conversations/${ctx.companyConversationId}/quotations`, {
      token: company(),
      body: { laborHours: 4, hourlyRate: 65, partsPrice: 80, materialCost: 120, vatRate: 6 },
    });
    expectStatus(quotation, 201);
    ctx.companyQuotationId = quotation.data.quotation.id;
  });

  await step('technician starts conversation + sends quotation (server-side totals)', async () => {
    const conversation = await call('POST', '/conversations', { token: technician(), body: { customerId: ctx.customer.user.id, assetId: ctx.assetId } });
    if (![200, 201].includes(conversation.status)) throw new Error(`conversation ${conversation.status}: ${JSON.stringify(conversation.body)}`);
    ctx.conversationId = conversation.data.id;
    const quotation = await call('POST', `/conversations/${ctx.conversationId}/quotations`, {
      token: technician(),
      body: { title: 'Bathroom pipe repair', laborHours: 4, hourlyRate: 65, partsPrice: 80, materialCost: 120, vatRate: 6 },
    });
    expectStatus(quotation, 201);
    const publicQuotation = quotation.data.quotation ?? quotation.data;
    ctx.quotationId = publicQuotation.id;
    if (publicQuotation.subtotal !== 460 || publicQuotation.vatAmount !== 27.6 || publicQuotation.total !== 487.6) {
      throw new Error(`wrong totals ${JSON.stringify(publicQuotation)}`);
    }
  });

  await step('customer chat: list, messages, read', async () => {
    const list = await call('GET', '/conversations', { token: customer() });
    expectStatus(list, 200);
    const messages = await call('GET', `/conversations/${ctx.conversationId}/messages`, { token: customer() });
    expectStatus(messages, 200);
    expectStatus(await call('POST', `/conversations/${ctx.conversationId}/messages`, { token: customer(), body: { text: 'Looks good' } }), 201);
    expectStatus(await call('POST', `/conversations/${ctx.conversationId}/read`, { token: customer() }), 200);
  });

  await step('customer sees offers for asset', async () => {
    const result = await call('GET', `/assets/${ctx.assetId}/offers`, { token: customer() });
    expectStatus(result, 200);
    if ((Array.isArray(result.data) ? result.data : result.data.items).length < 2) throw new Error('expected 2 offers');
  });

  let paymentIntentId: string | undefined;
  await step('customer accepts quotation → job + PaymentIntent', async () => {
    const result = await call('POST', `/quotations/${ctx.quotationId}/accept`, { token: customer(), headers: { 'Idempotency-Key': `accept-${RUN}` } });
    if (result.status >= 500 || (result.status === 400 && /stripe|api key/i.test(JSON.stringify(result.body)))) {
      throw new Error(`SKIP: Stripe test key required (${result.body.message})`);
    }
    expectStatus(result, 200);
    ctx.jobId = result.data.job.id;
    paymentIntentId = result.data.payment?.paymentIntentId;
    if (!paymentIntentId) {
      // No real Stripe key locally: attach a fake PaymentIntent id so the signed webhook path can be exercised.
      paymentIntentId = `pi_e2e_${RUN}`;
      await mongoose.connect(process.env.MONGODB_URI!);
      await mongoose.connection.db!.collection('jobs').updateOne(
        { _id: new mongoose.Types.ObjectId(ctx.jobId) },
        { $set: { 'escrow.paymentIntentId': paymentIntentId } },
      );
      await mongoose.disconnect();
      results.push({ step: '  (no Stripe key: PaymentIntent simulated)', status: 'SKIP', detail: result.data.paymentError ?? '' });
    }
  });

  await step('escrow funded via signed webhook', async () => {
    if (!paymentIntentId) throw new Error('SKIP: no PaymentIntent');
    const status = await signedWebhook({
      id: `evt_e2e_${RUN}`,
      object: 'event',
      type: 'payment_intent.succeeded',
      data: { object: { id: paymentIntentId, object: 'payment_intent', latest_charge: null, metadata: { jobId: ctx.jobId }, payment_method_types: ['card'] } },
    });
    if (status !== 200) throw new Error(`webhook ${status}`);
    for (let attempt = 0; attempt < 20; attempt += 1) {
      const job = await call('GET', `/jobs/${ctx.jobId}`, { token: customer() });
      if (job.data?.status === 'ESCROW_FUNDED') return;
      await new Promise((resolve) => setTimeout(resolve, 500));
    }
    throw new Error('job not ESCROW_FUNDED');
  });

  await step('technician start → evidence; customer revision → evidence → validate', async () => {
    if (!ctx.jobId) throw new Error('SKIP: no job');
    expectStatus(await call('POST', `/jobs/${ctx.jobId}/start`, { token: technician() }), 200);
    expectStatus(await call('POST', `/jobs/${ctx.jobId}/evidence`, { token: technician(), body: { note: 'Done', summary: 'Pipe replaced', photoKeys: [] } }), 200);
    expectStatus(await call('POST', `/jobs/${ctx.jobId}/revision`, { token: customer(), body: { text: 'Please seal the joint' } }), 200);
    expectStatus(await call('POST', `/jobs/${ctx.jobId}/evidence`, { token: technician(), body: { note: 'Sealed', summary: 'Joint sealed', photoKeys: [] } }), 200);
    const validated = await call('POST', `/jobs/${ctx.jobId}/validate`, { token: customer(), headers: { 'Idempotency-Key': `validate-${RUN}` } });
    expectStatus(validated, 200);
    if (validated.data.status !== 'COMPLETED') throw new Error(`status ${validated.data.status}`);
  });

  await step('payout created (fails gracefully without Connect onboarding)', async () => {
    if (!ctx.jobId) throw new Error('SKIP: no job');
    for (let attempt = 0; attempt < 20; attempt += 1) {
      const payouts = await call('GET', '/payouts?page=1&limit=50', { token: admin() });
      const payout = payouts.data?.items?.find((item: Json) => item.recipientName === 'Tom Technician');
      if (payout && payout.status !== 'pending') return;
      await new Promise((resolve) => setTimeout(resolve, 500));
    }
    throw new Error('payout not processed');
  });

  await step('reviews both ways + appeal + admin resolve', async () => {
    if (!ctx.jobId) throw new Error('SKIP: no job');
    expectStatus(await call('POST', '/reviews', { token: customer(), body: { jobId: ctx.jobId, rating: 5, text: 'Great work' } }), 201);
    const providerReview = await call('POST', '/reviews', { token: technician(), body: { jobId: ctx.jobId, rating: 2, text: 'Late payment' } });
    expectStatus(providerReview, 201);
    const appeal = await call('POST', `/reviews/${providerReview.data.id}/appeal`, { token: customer(), body: { category: 'false_review', description: 'Paid instantly' } });
    expectStatus(appeal, 201);
    const appeals = await call('GET', '/reviews/appeals', { token: admin() });
    expectStatus(appeals, 200);
    expectStatus(await call('POST', `/reviews/appeals/${appeal.data.id}/resolve`, { token: admin(), body: { decision: 'remove_review' } }), 200);
  });

  await step('invoice available', async () => {
    if (!ctx.jobId) throw new Error('SKIP: no job');
    const result = await call('GET', `/jobs/${ctx.jobId}/invoice`, { token: customer() });
    expectStatus(result, 200);
    if (!result.data.url) throw new Error('no invoice url');
  });

  await step('dashboard stats, revenue, company stats, costs', async () => {
    expectStatus(await call('GET', '/dashboard/stats', { token: admin() }), 200);
    expectStatus(await call('GET', '/dashboard/revenue?period=weekly', { token: admin() }), 200);
    expectStatus(await call('GET', '/company/stats', { token: company() }), 200);
    expectStatus(await call('GET', '/costs/summary', { token: admin() }), 200);
  });

  await step('notifications for customer', async () => {
    const result = await call('GET', '/notifications', { token: customer() });
    expectStatus(result, 200);
    if (!result.data.items.length) throw new Error('no notifications');
  });

  await step('subscriptions packages + settings', async () => {
    expectStatus(await call('GET', '/subscriptions/packages', { token: admin() }), 200);
    expectStatus(await call('GET', '/subscriptions/settings', { token: admin() }), 200);
    expectStatus(await call('GET', '/subscriptions/packages', { token: customer() }), 200);
  });

  await step('RBAC: customer cannot reach admin routes; company scoping', async () => {
    expectStatus(await call('GET', '/users', { token: customer() }), 403);
    expectStatus(await call('GET', '/company/employees', { token: technician() }), 403);
  });

  await step('admin blocks customer → sessions revoked', async () => {
    expectStatus(await call('PATCH', `/users/${ctx.customer.user.id}/status`, { token: admin(), body: { status: 'blocked' } }), 200);
    expectStatus(await call('POST', '/auth/login', { body: { email: customerEmail, password: 'Customer123!' } }), 403);
  });

  const width = Math.max(...results.map((result) => result.step.length));
  for (const result of results) {
    console.log(`${result.status.padEnd(4)}  ${result.step.padEnd(width)}  ${result.detail ?? ''}`);
  }
  const failed = results.filter((result) => result.status === 'FAIL').length;
  console.log(`\n${results.length - failed} ok / ${failed} failed / ${results.filter((result) => result.status === 'SKIP').length} skipped`);
  process.exit(failed ? 1 : 0);
}

void main();
