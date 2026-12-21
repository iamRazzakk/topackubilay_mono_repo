// Captures real backend responses as JSON fixtures for the app's model / repository tests.
// Needs the backend stack running (cd ../backend && docker compose up -d).
//
//   node tool/capture_fixtures.mjs
//
// Writes test/fixtures/*.json (only the `data` part of each envelope, plus a few full envelopes).
import { mkdirSync, writeFileSync } from 'node:fs';
import { createRequire } from 'node:module';
import { join, resolve } from 'node:path';

const backendDir = resolve('..', 'backend');
process.loadEnvFile(join(backendDir, '.env'));
const require = createRequire(join(backendDir, 'package.json'));
const Stripe = require('stripe');
const mongoose = require('mongoose');

const API = 'http://localhost:5000/api/v1';
const MAILPIT = 'http://localhost:8025';
const OUT = resolve('test', 'fixtures');
const RUN = Date.now().toString(36);
mkdirSync(OUT, { recursive: true });

async function call(method, path, { token, body, headers } = {}) {
  const response = await fetch(`${API}${path}`, {
    method,
    headers: {
      ...(body !== undefined ? { 'Content-Type': 'application/json' } : {}),
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
      ...headers,
    },
    body: body !== undefined ? JSON.stringify(body) : undefined,
  });
  const json = await response.json();
  if (!response.ok) throw new Error(`${method} ${path} → ${response.status} ${JSON.stringify(json)}`);
  return json;
}

// Tokens are replaced so no credentials end up in the repository.
const redact = (key, value) => (key === 'token' ? 'test-access-token' : key === 'refreshToken' ? 'test-refresh-token' : value);

const save = (name, value) => {
  writeFileSync(join(OUT, `${name}.json`), `${JSON.stringify(value, redact, 2)}\n`);
  console.log(`  ✓ ${name}.json`);
};

async function capture(name, method, path, options) {
  const envelope = await call(method, path, options);
  save(name, envelope.data);
  return envelope.data;
}

async function tempPassword(email) {
  for (let attempt = 0; attempt < 20; attempt += 1) {
    const list = await (await fetch(`${MAILPIT}/api/v1/search?query=${encodeURIComponent(`to:${email}`)}`)).json();
    const message = (list.messages ?? []).find((item) => String(item.Subject).includes('login details'));
    if (message) {
      const full = await (await fetch(`${MAILPIT}/api/v1/message/${message.ID}`)).json();
      return /Temporary password:\s*(\S+)/.exec(full.Text)?.[1];
    }
    await new Promise((done) => setTimeout(done, 500));
  }
  throw new Error(`no credentials email for ${email}`);
}

const waitFor = async (check) => {
  for (let attempt = 0; attempt < 30; attempt += 1) {
    const value = await check();
    if (value) return value;
    await new Promise((done) => setTimeout(done, 500));
  }
  throw new Error('timed out');
};

console.log('Capturing fixtures into test/fixtures');

// Error envelopes
const errorResponse = await fetch(`${API}/auth/login`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ email: 'bad', password: '' }),
});
save('error_validation_envelope', await errorResponse.json());

const admin = (await call('POST', '/auth/login', { body: { email: process.env.SEED_ADMIN_EMAIL, password: process.env.SEED_ADMIN_PASSWORD } })).data;

// Customer + technician
const customerSession = await capture('auth_session_customer', 'POST', '/auth/register', {
  body: { role: 'customer', name: 'Claire Customer', email: `fx.customer.${RUN}@example.com`, password: 'Customer123!' },
});
const customer = customerSession.token;
await call('PATCH', '/profile', { token: customer, body: { latitude: 50.8466, longitude: 4.3528, address: 'Grand-Place 1, Brussels', phone: '+32 470 11 22 33' } });
await capture('profile_user', 'GET', '/profile', { token: customer });

const technicianSession = await capture('auth_session_technician_pending', 'POST', '/auth/register', {
  body: { role: 'technician', name: 'Tom Technician', email: `fx.tech.${RUN}@example.com`, password: 'Technician123!', vatNumber: 'BE 0123.456.789' },
});
await call('POST', `/technicians/applications/${technicianSession.user.id}/approve`, { token: admin.token });
const technician = (await call('POST', '/auth/login', { body: { email: `fx.tech.${RUN}@example.com`, password: 'Technician123!' } })).data.token;

const categories = await capture('service_categories', 'GET', '/service-categories');
await call('PATCH', '/technicians/me/operations', {
  token: technician,
  body: { openHour: '08:00', closeHour: '18:00', dispatchZoneKm: 30, routeOpportunitiesEnabled: true, latitude: 50.8503, longitude: 4.3517 },
});
await call('PUT', '/technicians/me/categories', { token: technician, body: { categoryIds: [categories[0].id] } });
await call('POST', '/technicians/me/services', { token: technician, body: { name: 'Plumbing', price: 65, level: 'regular', categoryId: categories[0].id } });
await call('POST', '/technicians/me/services', { token: technician, body: { name: 'Plumbing', price: 165, level: 'emergency', categoryId: categories[0].id } });
await capture('technician_me', 'GET', '/technicians/me', { token: technician });

await capture('artisans_page', 'GET', '/artisans?lat=50.8466&lng=4.3528&limit=5', { token: customer });
await capture('artisan_detail_technician', 'GET', `/artisans/technician/${technicianSession.user.id}`, { token: customer });
await capture('grants', 'GET', '/grants', { token: customer });
await capture('subscription_packages', 'GET', '/subscriptions/packages', { token: customer });
await capture('site_content_privacy', 'GET', '/settings/content/privacy');

// Upload
const presign = await capture('upload_presign', 'POST', '/uploads/presign', {
  token: customer,
  body: { purpose: 'asset_image', contentType: 'image/png', size: 68, fileName: 'tank.png' },
});
const png = Buffer.from('89504e470d0a1a0a0000000d49484452000000010000000108060000001f15c4890000000d49444154789c6360000002000154a24f5d0000000049454e44ae426082', 'hex');
await fetch(presign.url, { method: 'PUT', headers: presign.headers, body: png });

// Asset → opportunities → chat → quotation
const asset = await capture('asset', 'POST', '/assets', {
  token: customer,
  body: {
    name: 'Water tank',
    categoryId: categories[0].id,
    kind: 'annual_recurring',
    month: 6,
    day: 15,
    urgency: 'high',
    description: 'Annual inspection of the attic water tank',
    imageKeys: [presign.key],
  },
});
await capture('assets_page', 'GET', '/assets', { token: customer });
await capture('opportunities_page', 'GET', '/opportunities?kind=all', { token: technician });

const conversation = await capture('conversation', 'POST', '/conversations', {
  token: technician,
  body: { customerId: customerSession.user.id, assetId: asset.id },
});
await call('POST', `/conversations/${conversation.id}/messages`, { token: customer, body: { text: 'Hello, can you inspect my water tank?' } });
await call('POST', `/conversations/${conversation.id}/messages`, { token: technician, body: { text: 'Sure, I will send you a quotation.' } });
const quotationMessage = await capture('message_with_quotation', 'POST', `/conversations/${conversation.id}/quotations`, {
  token: technician,
  body: { title: 'Water tank inspection & seal', description: 'Inspection and resealing', laborHours: 4, hourlyRate: 65, partsPrice: 80, materialCost: 120, vatRate: 6 },
});
await capture('conversations_page_customer', 'GET', '/conversations', { token: customer });
await capture('messages_page', 'GET', `/conversations/${conversation.id}/messages?limit=30`, { token: customer });
await capture('asset_offers', 'GET', `/assets/${asset.id}/offers`, { token: customer });
await capture('quotations_page', 'GET', '/quotations', { token: customer });

// Accept → job (AWAITING_PAYMENT) → simulated webhook → funded
const quotationId = quotationMessage.quotation.id;
const accept = await capture('accept_quotation_result', 'POST', `/quotations/${quotationId}/accept`, {
  token: customer,
  headers: { 'Idempotency-Key': `fx-accept-${RUN}` },
});
const jobId = accept.job.id;
save('job_awaiting_payment', accept.job);

const paymentIntentId = accept.payment?.paymentIntentId ?? `pi_fx_${RUN}`;
if (!accept.payment) {
  await mongoose.connect(process.env.MONGODB_URI);
  await mongoose.connection.db.collection('jobs').updateOne({ _id: new mongoose.Types.ObjectId(jobId) }, { $set: { 'escrow.paymentIntentId': paymentIntentId } });
  await mongoose.disconnect();
}
const event = {
  id: `evt_fx_${RUN}`,
  object: 'event',
  type: 'payment_intent.succeeded',
  data: { object: { id: paymentIntentId, object: 'payment_intent', latest_charge: null, metadata: { jobId }, payment_method_types: ['bancontact'] } },
};
const payload = JSON.stringify(event);
await fetch(`${API}/webhooks/stripe`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json', 'stripe-signature': Stripe.webhooks.generateTestHeaderString({ payload, secret: process.env.STRIPE_WEBHOOK_SECRET }) },
  body: payload,
});
await waitFor(async () => (await call('GET', `/jobs/${jobId}`, { token: customer })).data.status === 'ESCROW_FUNDED');
await capture('job_escrow_funded', 'GET', `/jobs/${jobId}`, { token: customer });

await call('POST', `/jobs/${jobId}/start`, { token: technician });
await call('POST', `/jobs/${jobId}/evidence`, { token: technician, body: { note: 'Seal replaced', summary: 'Tank inspected, inlet seal replaced', photoKeys: [] } });
await capture('job_evidence_submitted_technician_view', 'GET', `/jobs/${jobId}`, { token: technician });
await call('POST', `/jobs/${jobId}/validate`, { token: customer, headers: { 'Idempotency-Key': `fx-validate-${RUN}` } });
await capture('job_completed', 'GET', `/jobs/${jobId}`, { token: customer });
await capture('jobs_page_customer', 'GET', '/jobs?group=all', { token: customer });

// Reviews, notifications, earnings
const review = await capture('review', 'POST', '/reviews', { token: customer, body: { jobId, rating: 5, text: 'Fast and professional' } });
await capture('reviews_page', 'GET', `/reviews?targetType=technician&targetId=${technicianSession.user.id}`, { token: customer });
const technicianReview = (await call('POST', '/reviews', { token: technician, body: { jobId, rating: 3, text: 'Slow to reply' } })).data;
await capture('appeal', 'POST', `/reviews/${technicianReview.id}/appeal`, { token: customer, body: { category: 'false_review', description: 'I replied within the hour' } });
await capture('my_reviews_page', 'GET', '/reviews/me', { token: customer });
await capture('my_appeals_page', 'GET', '/reviews/appeals/me', { token: customer });
await capture('notifications_page', 'GET', '/notifications', { token: customer });
await waitFor(async () => (await call('GET', '/earnings/payouts', { token: technician })).data.items.length > 0);
await capture('earnings_summary', 'GET', '/earnings/summary', { token: technician });
await capture('earnings_payouts_page', 'GET', '/earnings/payouts', { token: technician });
await capture('connect_status', 'GET', '/connect/status', { token: technician });
await capture('invoice', 'GET', `/jobs/${jobId}/invoice`, { token: customer });
await capture('artisan_projects_page', 'GET', `/artisans/technician/${technicianSession.user.id}/projects`, { token: customer });

// Company employee (assigned job view)
const companyEmail = `fx.company.${RUN}@example.com`;
const company = (await call('POST', '/companies', { token: admin.token, body: { name: `BELPRO ${RUN}`, email: companyEmail, phone: '+32 470 12 34 56', note: '' } })).data;
const companyPassword = await tempPassword(companyEmail);
const companyToken = (await call('POST', '/auth/login', { body: { email: companyEmail, password: companyPassword } })).data.token;
const employeeEmail = `fx.employee.${RUN}@example.com`;
await call('POST', '/company/employees', { token: companyToken, body: { name: 'Jan Peeters', email: employeeEmail, phone: '+32 470 00 00 01', skill: 'Electrician', note: '' } });
const employeePassword = await tempPassword(employeeEmail);
await capture('auth_session_employee', 'POST', '/auth/login', { body: { email: employeeEmail, password: employeePassword } });
void company;
void review;

console.log('Done.');
process.exit(0);
