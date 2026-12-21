# Belwork Backend — High-Level Design (HLD)

> Status: v1, implemented 2026-12-12. All modules in §6 are built and covered by `npm run test:e2e`; the full endpoint list is in [API.md](API.md).
> Scope: the backend for the Flutter app (Customer, Technician, Company Employee) and the React dashboard (Super Admin, Company Admin).
> Product spec: [`../../docs/Belwork_System_Flow.md`](../../docs/Belwork_System_Flow.md)

---

## 1. Goals and constraints

| Area | Target |
|------|--------|
| Stack | Node.js 22 · Express 5 · TypeScript · MongoDB 8 · Redis 7 · BullMQ · Nodemailer · Stripe · Docker |
| Scale, launch | ~50k users (the dashboard design shows 48k), ~500 concurrent sockets, ~50 req/s peak |
| Scale, design headroom | 10× that with no code changes: only more replicas and bigger managed DB/Redis tiers |
| Availability | 99.9% for the API; payments must never be lost or double-applied |
| Latency | p95 < 300 ms for reads, < 600 ms for writes (anything slow goes to a queue) |
| Region and compliance | EU hosting (Belgium/GDPR): Mongo Atlas and Redis in `eu-west`/`eu-central`; KYC documents private and kept under a retention policy |
| Money | Integer cents everywhere, a double-entry ledger, idempotent Stripe calls and webhooks |

## 2. Architecture overview

```mermaid
flowchart LR
  subgraph Clients
    APP[Flutter app<br/>customer · technician · employee]
    DASH[React dashboard<br/>super admin · company admin]
  end

  APP & DASH -->|HTTPS REST /api/v1| LB[Load balancer / Nginx<br/>TLS, gzip]
  APP & DASH -->|WSS socket.io| LB
  STRIPE[(Stripe<br/>Payments · Connect · Billing)] -->|webhooks| LB

  LB --> API1[API replica 1]
  LB --> API2[API replica N]

  API1 & API2 --> MONGO[(MongoDB replica set)]
  API1 & API2 --> REDIS[(Redis<br/>cache · rate limit · sessions<br/>queues · socket pub/sub)]
  API1 & API2 -->|files| S3[(Local disk on the VPS<br/>backend/uploads)]
  API1 & API2 -->|create intents, accounts| STRIPE

  REDIS --> W1[Worker replica 1]
  REDIS --> W2[Worker replica N]
  W1 & W2 --> MONGO
  W1 & W2 --> SMTP[SMTP provider<br/>Nodemailer]
  W1 & W2 --> FCM[FCM / APNs push]
  W1 & W2 --> STRIPE
  W1 & W2 -->|emit via Redis| REDIS
```

**One codebase, one Docker image, two process roles:**

| Process | Entry | Responsibility | Scales on |
|---------|-------|----------------|-----------|
| `api` | `src/server.ts` | REST, Socket.IO gateway, Stripe webhook intake (verify → store → enqueue), seed + bucket setup at boot | CPU / request rate |
| `worker` | `src/worker.ts` | Emails, Stripe event processing, payouts, push notifications, cron jobs | Queue depth |

### Why a modular monolith (not microservices)

- At this scale one deployable is cheaper and faster to change. Modules stay apart through code boundaries (`src/modules/<domain>`), and all schemas live in `src/models`.
- The API stays **stateless**: sessions live in Redis and files in object storage. Horizontal scaling is therefore just "more replicas".
- If one module later needs to scale on its own (most likely chat), it can be lifted out because it talks to the rest only through its service interface and queues.

## 3. Code layout

```
backend/src
├── config/          env (zod-validated, fail-fast), logger (pino)
├── infra/           db/mongo + seed · cache/redis + cache · queue/queues · mail · payment/stripe · realtime/socket + emitter · storage
├── models/          every Mongoose schema (single source of truth)
├── shared/          errors · http (envelope, pagination, paginate) · middlewares (auth, validate, rate limit, idempotency, errors) · utils (money, sanitize, transaction)
├── modules/         one folder per domain: *.schemas.ts · *.service.ts · *.routes.ts
├── jobs/            BullMQ processors (one per queue)
├── app.ts           Express app composition (all route mounts)
├── server.ts        API process
└── worker.ts        worker process
```

Rules: routes hold no business logic; services never touch `req`/`res`; modules call each other only through exported services; side effects (mail, push, Stripe transfers) go through queues.

## 4. API conventions (the contract with both clients)

The dashboard was built against a mock, and these conventions match it exactly:

- **Base path:** `/api/v1`
- **Envelope:** `{ success, message, data }`. Errors: `{ success: false, message, data: null, errors?: [{ field, message }] }`
- **Pagination:** `?page=&limit=&search=` returns `data: { items, meta: { page, limit, total, totalPages } }`. Chat messages use **cursor** pagination (`?before=<messageId>&limit=30` returns `{ items, nextCursor }`) because the list grows without bound.
- **Auth:** `Authorization: Bearer <accessToken>`. Login, refresh and change-password return `{ token, refreshToken, user }`.
- **Status codes:** 400 validation · 401 unauthenticated · 403 role/tenant · 404 · 409 duplicate or invalid state transition · 429 rate limited.
- **Idempotency:** POSTs that move money (`/quotations/:id/accept`, `/jobs/:id/payment`, `/jobs/:id/validate`, `/jobs/:id/resolve`, `/earnings/withdraw`) require an `Idempotency-Key` header. The first response is stored in Redis for 24 h and replayed on retries; Stripe calls also carry their own idempotency keys.

### Roles

| Backend role | Client | Notes |
|--------------|--------|-------|
| `customer` | app | Was called `user` in the original dashboard mock; the dashboard is updated |
| `technician` | app | Status `pending` until a Super Admin approves VAT + CBE |
| `employee` | app | Created by a company admin; has `companyId` |
| `company_admin` | dashboard | Has `companyId`; every `/company/*` query is scoped by `req.user.companyId` from the token, never from the request |
| `admin` | dashboard | Super Admin (seeded at first boot) |

## 5. Data model (MongoDB)

All collections have `createdAt`/`updatedAt` and use soft delete (`deletedAt`) where users can delete their data. Money fields are integers in cents, with a `currency` field (`eur`).

| Collection | Key fields | Key indexes |
|------------|------------|-------------|
| `users` | name, email, passwordHash, role, status, companyId, skill/note (employees), address, location, authProviders{google,apple}, stripeCustomerId, rating, language | `email` unique · `{role,status,createdAt}` · `{companyId,role}` · `location: 2dsphere` |
| `technician_profiles` | userId, vatNumber, cbeDocument{key,name}, categories[], services[{name,priceCents,level}], openHour, closeHour, dispatchZoneKm, **location (GeoJSON Point)**, stripeAccountId, payoutsEnabled, rating{average,count} | `userId` unique · **`location: 2dsphere`** · `categories` |
| `companies` | name, email, phone, note, bio, logo, verification{status, vatNumber, registrationDocument, identityDocument, rejectionReason, submittedAt, reviewedBy}, status, location, dispatchZoneKm, stripeAccountId, payoutsEnabled, rating | `email` unique · `{status,createdAt}` · `location: 2dsphere` |
| `service_categories` | name, nameLower, icon, startingRateCents, sortOrder, isActive | `nameLower` unique |
| `assets` (customer planner) | customerId, name, categoryId, kind (annual_recurring\|dispatch), month, day, urgency, description, imageKeys[], location, nextInspectionAt, status | `{customerId}` · `location: 2dsphere` · `nextInspectionAt` |
| `jobs` | code, customerId, provider{type: technician\|company, id}, assignedEmployeeId, quotationId, status (see §7), statusHistory[], amounts{subtotal, vat, total, commission, providerAmount}, escrow{paymentIntentId, chargeId, paymentMethod, fundedAt, releasedAt, refundedAt}, evidence[], revisions[], dispute{}, invoice{number, key} | `code` unique · `quotationId` unique · `{customerId,status}` · `{"provider.id",status}` · `{assignedEmployeeId,status}` · `{status,evidenceSubmittedAt}` |
| `quotations` (Devis) | conversationId, customerId, provider, assetId, laborHours, hourlyRateCents, partsCents, materialCents, vatRate (6\|21), laborCents, subtotalCents, vatCents, totalCents, status (sent\|accepted\|declined\|withdrawn), jobId | `{conversationId,createdAt}` · `{customerId,status}` · `{assetId,status}` |
| `conversations` | customerId, provider{type,id}, assetId, jobId, title, category, lastMessage{text, at}, unread{customer, provider} | unique `{customerId, provider.id, assetId}` · `{customerId, updatedAt}` · `{provider.id, updatedAt}` |
| `messages` | conversationId, senderId, senderSide, text, quotationId, attachments[], readAt | **`{conversationId, _id:-1}`** (cursor pagination) |
| `ledger_entries` | type (escrow_fund\|escrow_release\|commission\|refund\|payout\|subscription), jobId, debitAccount, creditAccount, amountCents, provider (stripe\|bancontact), stripeRef, idempotencyKey | `idempotencyKey` unique · `{jobId}` · `{type,createdAt}` |
| `payouts` | recipientType, recipientId, recipientName, jobId, amountCents, stripeTransferId, stripeAccountId, method, status (pending\|paid\|failed), failureReason, attempts | `{status,createdAt}` · `jobId` unique · `stripeTransferId` |
| `reviews` | code, jobId, authorId/role, target{type, id}, rating, text, status (visible\|removed) | `code` unique · `{target.id, status, createdAt}` · `{jobId,authorId}` unique |
| `review_appeals` | code (APP-xxxxx), reviewId, appellant, category, description, status (open\|review_removed\|dismissed), decidedBy | `code` unique · `{status,createdAt}` |
| `subscription_packages` | packageId, name, priceCents, audience, interval, durationMonths, features[], stripeProductId, **stripePriceId**, isActive | `packageId` unique |
| `subscriptions` | userId, packageId, stripeSubscriptionId, status, currentPeriodEnd, cancelAtPeriodEnd | `{userId,status}` · `stripeSubscriptionId` unique |
| `grants` | amountCents, title, subtitle, learnMoreUrl, category (all\|brussels\|flanders\|wallonia), subsidyFor | `{category, createdAt}` |
| `site_content` | type (terms\|privacy\|about), content (sanitised HTML), updatedBy | `type` unique |
| `settings` | key, value (`subscriptions.enabled`, `escrow.autoReleaseHours`, `escrow.maxRevisions`, `commission.bps`, `costs.summary`) | `key` unique |
| `counters` | sequential codes (JOB-, INV-, RV-, APP-) | `_id` |
| `notifications` | userId, type, title, body, data, readAt | `{userId, createdAt:-1}` · TTL 90 d |
| `device_tokens` | userId, token, platform | `token` unique · `userId` |
| `stripe_events` | eventId, type, payload, status, attempts | `eventId` unique |
| `daily_stats` | date, new users by role, commissionCents, subscriptionCents, escrowFundedCents, completedJobs | `date` unique; rolled up by the worker every 30 min for dashboard charts |

**Data rules:**
- Anything that changes **job status + money** together runs in a **Mongo transaction** (this is why the replica set is needed, locally too).
- Quotation totals are always **computed on the server** (labour × rate + parts + materials; VAT 6/21 %; rounded to cents). The client's numbers are never trusted.
- Dashboard overview numbers come from cached aggregates (60 s) and `daily_stats`, not from scanning collections on every page load.

## 6. Modules

All 128 endpoints with their access level are listed in [API.md](API.md). Summary:

| Module | Responsibility | Used by |
|--------|----------------|---------|
| auth | register (customer / technician), login, Google & Apple sign-in (server-side token verification), refresh rotation, logout, OTP password reset, change password | all |
| profile | own profile, location, avatar, GDPR delete (anonymise) | all |
| users | admin list / block / delete of customers | admin |
| technicians | admin approval queue with reasons; technician self-service (operations, dispatch zone, services, categories, verification docs) | admin, app |
| artisans | combined technician + company directory with distance, detail, past projects | app |
| companies | admin CRUD (creates the company_admin login and emails credentials), verification approve/reject; company profile and verification upload (multipart or presigned) | admin, company |
| employees | company staff CRUD with emailed credentials | company |
| uploads | presigned PUT URLs by purpose; signed GET URLs for private files | all |
| catalog / settings | service categories, grants, policy pages (sanitised), platform settings | all / admin |
| assets | customer planner, offers matrix, geo opportunities, company "available work", inspection reminders | app, company |
| chat | conversations, cursor-paged messages, read receipts, socket events, company dashboard aliases | app, company |
| quotations | create (server-side totals), withdraw, accept (creates job + PaymentIntent), decline | app, company |
| jobs | lifecycle (assign, start, evidence, revision, validate, dispute, resolve, cancel), invoices, auto-release, company stats | app, company, admin |
| payments | Stripe Connect onboarding, earnings, withdraw, admin payouts + retry, Stripe webhook handlers | technician, company, admin |
| reviews | two-way reviews, rating aggregates, appeals + admin decisions | app, admin |
| notifications | in-app list, read, device tokens, FCM push | app |
| subscriptions | packages (synced to Stripe Prices), checkout (PaymentSheet or Checkout Session), cancel, portal, entitlements | all |
| dashboard | overview stats, revenue series, costs | admin |

## 7. Job and escrow lifecycle

```mermaid
stateDiagram-v2
  [*] --> AWAITING_PAYMENT: customer accepts quotation
  AWAITING_PAYMENT --> ESCROW_FUNDED: webhook payment_intent.succeeded
  AWAITING_PAYMENT --> CANCELLED: customer cancels
  ESCROW_FUNDED --> ASSIGNED: company assigns employee
  ESCROW_FUNDED --> IN_PROGRESS: technician starts
  ASSIGNED --> IN_PROGRESS: employee starts
  IN_PROGRESS --> EVIDENCE_SUBMITTED: end task + evidence
  EVIDENCE_SUBMITTED --> IN_PROGRESS: customer requests revision
  EVIDENCE_SUBMITTED --> COMPLETED: customer validates / auto-release timer
  COMPLETED --> PAID_OUT: transfer to connected account
  ESCROW_FUNDED --> DISPUTED
  ASSIGNED --> DISPUTED
  IN_PROGRESS --> DISPUTED
  EVIDENCE_SUBMITTED --> DISPUTED
  ESCROW_FUNDED --> REFUNDED: admin refund
  DISPUTED --> COMPLETED: admin releases
  DISPUTED --> REFUNDED: admin refunds
```

- Transitions live in one table, `modules/jobs/stateMachine.ts` (unit-tested). A request for an invalid transition gets **409**. Socket events and notifications go out only after the transaction commits.
- **Escrow funding is confirmed only by the webhook**, never by the client saying "payment done".
- **Auto-release:** a cron job every 15 min completes jobs that have sat in `EVIDENCE_SUBMITTED` longer than `escrow.autoReleaseHours` (default 72 h, a placeholder). After `escrow.maxRevisions` (default 3) further revisions are refused with a suggestion to open a dispute.

## 8. Payments with Stripe

### 8.1 Model: Stripe Connect, "separate charges and transfers"

```mermaid
sequenceDiagram
  participant C as Customer app
  participant API
  participant S as Stripe
  participant W as Worker
  participant T as Technician / Company (connected account)

  C->>API: POST /quotations/:id/accept (Idempotency-Key)
  API->>S: PaymentIntent (amount=total, methods=card,bancontact, transfer_group=job_id, metadata.jobId)
  API-->>C: clientSecret + ephemeralKey + customerId
  C->>S: confirm with Stripe SDK (PaymentSheet: card / Bancontact)
  S-->>API: webhook payment_intent.succeeded
  API->>W: enqueue (stripe-events)
  W->>W: tx: job ESCROW_FUNDED + ledger(customer→escrow)
  Note over W: ... work done, customer validates ...
  W->>W: tx: job COMPLETED + ledger(escrow→provider, escrow→commission)
  W->>S: Transfer(amount − commission, destination=acct_x, source_transaction=charge)
  W->>W: tx: payout paid + job PAID_OUT + ledger(provider→stripe)
  S-->>T: automatic payout to the provider's bank
```

- **Customer pays the platform.** Funds stay in the platform balance while the job is in escrow, and are then moved to the provider with a **Transfer**. Commission = total − transferred amount (`commission.bps`, default 10%).
- **Providers** (independent technicians and companies) onboard as **Connect accounts** with Express-equivalent controller settings, through Account Links. `account.updated` keeps `payoutsEnabled` in sync and re-queues payouts that failed for lack of onboarding. Employees never get accounts: company jobs are transferred to the company.
- **Bancontact** is a PaymentIntent payment method (`bancontact`). Both card and Bancontact go through the Flutter Stripe SDK's PaymentSheet.
- **Withdraw Net Earnings:** `POST /earnings/withdraw` pays out the connected account's available balance. The Super Admin's **Payout history** is the `payouts` collection, and **Retry** re-enqueues a failed transfer.
- **Subscriptions** (Premium €4.99): Stripe Billing. Each paid package maps to a Stripe Price (a new Price is created when the price changes; Prices are immutable). Sign-up goes through PaymentSheet (app) or Checkout Session (web), with card or SEPA Direct Debit for renewals. `invoice.paid` and `customer.subscription.*` webhooks drive the local copy and the revenue ledger.

### 8.2 Reliability rules (implemented)

1. Webhook intake verifies the signature on the raw body, **upserts into `stripe_events` by `eventId`** and enqueues with `jobId = eventId`. Duplicates become no-ops.
2. Processors are idempotent: they check the current state before writing, and ledger entries have a unique `idempotencyKey`.
3. Every Stripe write call passes an `idempotencyKey` (e.g. `pi:<jobId>`, `transfer:<payoutId>`, `refund:<jobId>`).
4. Still to build: a nightly **reconciliation** job that compares ledger totals with Stripe balance transactions and alerts on drift.

### 8.3 Compliance flags to clear before launch

- **Holding escrow funds:** keeping customer money on the platform balance for long periods is regulated in the EU. Confirm the escrow window and model with Stripe and a Belgian payments lawyer. Stripe also limits how long funds can sit before transfer (about 90 days).
- **"Wallet / Add Balance"** (the customer profile in the spec) is stored value, i.e. e-money. **It is deliberately not built**: the platform charges per job.
- Invoices follow Belgian VAT requirements: sequential `INV-<year>-<n>` numbering, provider VAT number, and a 6/21 % breakdown with the legal basis for 6 %. Invoice PDFs are generated by the worker and stored privately. Two simultaneous generations can in rare cases skip a number; confirm with the accountant whether that is acceptable or serialise generation.

## 9. Asynchronous work (BullMQ)

| Queue | Producers | Jobs | Notes |
|-------|-----------|------|-------|
| `email` | auth, employees, companies, technicians, invoices | welcome, credentials, OTP, approval decisions, invoice, generic | 5 attempts, exponential backoff |
| `stripe-events` | webhook route | one job per Stripe event | `jobId = eventId` for dedupe |
| `payouts` | job completion, admin retry, Connect onboarding finished | create the Transfer, update the payout | only transient Stripe errors are retried |
| `notifications` | every module through `notifyUsers()` | FCM push to all devices of the user (in-app row + socket event are written synchronously) | dead tokens are removed; skipped when FCM isn't configured |
| `scheduled` | `upsertJobScheduler` in the worker (Europe/Brussels time) | escrow auto-release (15 min), inspection reminders (daily 08:00), subscription sync (hourly), `daily_stats` rollup (30 min) | idempotent; safe to run on many workers |

Operational settings: Redis runs `noeviction` + AOF (already in compose). Failed jobs are kept 7 days. Still to add: **Bull Board** (admin-only route) to inspect and retry them.

## 10. Realtime chat and live updates

- **Socket.IO** runs inside the API process with the **Redis adapter**, so events reach users on any replica. Rooms are `user:<id>`, `company:<id>` and `conversation:<id>`.
- The handshake authenticates with the access token (a bad token fails with `unauthorized`). `conversation:join` checks participation before joining; typing indicators are relayed only from joined sockets.
- Messages are **written to Mongo first, then emitted** (`message:new`), so nothing exists only in memory. The other side also gets an in-app notification and a push.
- Any process (including the worker) emits through `@socket.io/redis-emitter` without opening sockets: `job:updated`, `quotation:updated`, `notification:new`.
- Clients use `transports: ['websocket']`, so the load balancer needs no sticky sessions.
- Free-tier limits are enforced in Redis counters per user (`modules/subscriptions/entitlements.ts`; the numbers are placeholders until the client decides).
- When chat outgrows the API (around 10k+ concurrent sockets), run the same code as a separate `realtime` service; the adapter makes this a deployment change only.

## 11. Files

- Clients upload **directly to object storage** with presigned PUT URLs (`POST /uploads/presign`). The API never streams file bodies, except the company verification endpoint, which also accepts multipart for the current dashboard form. Limits: 10 MB (5 MB avatars); PDF/JPG/PNG/WebP, checked by purpose.
- Object keys start with `<purpose>/<ownerId>/`, so ownership is verified from the key before it is attached to any record.
- **Private bucket** for KYC (CBE, registration PDF, director ID), job evidence, chat attachments and invoices. These are read through **short-lived signed GET URLs** (5 min; invoice emails 7 days).
- **Public bucket + CDN** for avatars and logos.
- Storage is the **VPS disk** (`FILES_DIR`, `backend/uploads` in compose), no S3. The DB stores only keys. Public files: `<PUBLIC_URL>/files/<key>`. Private files: `<PUBLIC_URL>/files/private/<key>?expires=&sig=` (HMAC-signed, expiring). Presigned uploads point at `PUT <PUBLIC_URL>/files/upload/<token>` on the API. Back up `backend/uploads` together with MongoDB.

## 12. Security

| Concern | Measure |
|---------|---------|
| Auth | Access JWT 15 min. Refresh token 30 d, **rotated on every use**, with a Redis session per device. Logout, password change, reset and block revoke all sessions |
| Passwords | bcrypt cost 12. Reset uses a 6-digit OTP, stored as a hash in Redis with a 10 min TTL and at most 5 attempts. Responses never reveal whether an account exists. Accounts created by admins get a temporary password and `mustChangePassword` |
| Social login | Google and Apple ID tokens verified on the server, then linked to `users.authProviders` (only when the provider says the email is verified) |
| Authorisation | `authorize(...roles)` on every router plus **tenant scoping**: company data is always filtered by `companyId` from the token. Ownership checks live in services. Company admins and employees are blocked when their company is inactive |
| Input | zod on every body, query and param. Search strings are regex-escaped. Mongo operator injection is blocked by zod's strict types |
| Abuse | Redis rate limits: 300/min global and 10/min on auth routes; per-user chat limits for the free tier |
| HTML content | Policy pages are **sanitised on the server** (`sanitize-html`) and again in the dashboard (DOMPurify) |
| Transport and headers | TLS at the load balancer, `helmet`, a CORS allow-list from env |
| Secrets | Only env vars; zod refuses to boot without them. Production uses the platform's secret manager |
| GDPR | EU region. Delete account = anonymise PII and keep financial records (legal retention). To add: data export endpoint, scheduled deletion of KYC files N months after a decision |
| Logs | Compact access logs (method, path, status, user id); pino redacts the `authorization` header, cookies, passwords and tokens |

## 13. Scalability plan

| Stage | Users | Topology |
|-------|-------|----------|
| **MVP** | ≤ 50k | 2 × API, 1–2 × worker, Atlas M10 (3-node replica set), managed Redis 1 GB, S3/R2 + CDN |
| **Growth** | ≤ 500k | 3–6 × API (autoscale on CPU), workers autoscaled on queue depth, Atlas M30+, secondary reads for analytics, separate Redis for queues vs cache |
| **Scale-out** | 1M+ | Split realtime into its own service, shard `messages` by `conversationId`, partition hot queues, consider Atlas Search for the artisan directory |

Levers built in from day one:
1. **Stateless API.** Nothing in memory that matters, so any replica can serve any request.
2. **Queues for every side effect.** Slow or flaky dependencies (SMTP, Stripe, FCM) never block requests and are retried automatically.
3. **Indexes designed from the query list in §5.** Geo queries (`2dsphere` + `$geoNear`) handle opportunities and "technicians near me". Cursor pagination is used for unbounded lists.
4. **Caching:** service categories, grants, site content and settings (read-heavy, rarely changed) are cached in Redis and invalidated on admin write. Dashboard aggregates are cached and pre-rolled into `daily_stats`.
5. **Connection pools:** Mongo `maxPoolSize` 50 per replica. Redis connections are kept separate for app, queue producer, workers, socket pub/sub and the emitter.
6. **Graceful shutdown** on SIGTERM drains HTTP, sockets and workers, so rolling deploys drop nothing.

## 14. Observability and operations

- **Logs:** structured JSON from pino, with `service` = `belwork-api` / `belwork-worker`, request ID and user ID, shipped to Grafana Loki, Datadog or ELK.
- **Health:** `/health/live` (process) and `/health/ready` (Mongo + Redis), used by Docker and orchestrator health checks.
- **To add:** Sentry for the API, the worker, Flutter and React; OpenTelemetry metrics (HTTP latency, queue depth, job failures, webhook lag, active sockets) with alerts on `stripe-events` failures, failed payouts and growing queues.
- **Backups:** Atlas continuous backup with point-in-time restore; a restore test every quarter.
- **Cost Monitoring page** (Super Admin): values are entered through `PUT /costs/summary` today; later fed from a cloud billing export plus Stripe fees.

## 15. Environments and deployment

| Env | Where | Data |
|-----|-------|------|
| local | `docker compose up` (api, worker, mongo rs, redis, mailpit, optional stripe-cli; files on local disk) | Stripe test mode |
| staging | Same image on the hosting platform; Atlas and Redis on small tiers | Stripe test mode |
| production | AWS ECS Fargate / DigitalOcean App Platform / Fly.io (EU region) behind an ALB; Atlas (EU); ElastiCache or Upstash Redis; R2/S3 | Stripe live |

**CI/CD (to set up)** with GitHub Actions: typecheck → unit tests → build the image → run the e2e test against a compose stack → push to the registry → deploy staging → manual promote to prod.

## 16. Findings from the client review that affect the backend

| # | Finding | Resolution |
|---|---------|------------|
| 1 | Dashboard and app had **never called a real API**; the dashboard production build shipped with `VITE_USE_MOCK=true` | Backend built to the dashboard contract (§4); dashboard switched to the real API (mock mode kept for demos) |
| 2 | Dashboard called customers `role: 'user'` | Backend uses `customer`; dashboard types updated |
| 3 | Company verification: 2 documents on the company side, 1 on the admin side, reject without reason | `companies.verification{...}` with both documents; approve/reject endpoints with a required reason; dashboard admin modal shows both documents |
| 4 | Technician reject sent no reason | `reject {reason}`, emailed to the technician |
| 5 | Chat messages unpaginated; no realtime, read status or unread count | Cursor pagination, socket events, read endpoints, unread counts (dashboard wired) |
| 6 | Dashboard JWT in localStorage without refresh | Short access token plus rotating refresh; the dashboard refreshes transparently |
| 7 | Policy HTML rendered without sanitising | Sanitised on the server and in the dashboard |
| 8 | App has no network layer, no models, no role persistence, no employee role, 4 missing routes | Being integrated in the app (network layer, session, role navigation, screens) |
| 9 | App Devis totals hardcoded and wrong (6 % of €460 shown as €487) | Totals computed on the server (€487.60), verified by unit and e2e tests |
| 10 | Missing designs: job assignment, company earnings, disputes, notifications, payment screen, maps | Endpoints exist (assign, connect/earnings, disputes, notifications, PaymentSheet params); UI designs still needed |

## 17. Build status

| Phase | Scope | Status |
|-------|-------|--------|
| 1. Foundation | config, logging, errors, envelope, auth, profile, rate limits, Stripe webhook inbox, queues, Socket.IO, Docker | Done |
| 2. Admin core | users, technicians + applications, companies + verification, categories, grants, site content, uploads (presign) | Done |
| 3. Marketplace | technician profile/services, assets, geo opportunities, conversations (REST + socket), quotations | Done |
| 4. Money | Connect onboarding, escrow PaymentIntent, state machine, evidence/revision, validate → transfer, ledger, payouts, invoice PDF, disputes, refunds | Done |
| 5. Company | employees, assignment, company profile, stats, work, chat | Done |
| 6. Engagement | reviews + appeals, notifications + FCM push, subscriptions (Billing), entitlements, inspection reminders | Done |
| 7. Ops | daily stats rollup, auto-release, subscription sync, unit tests, e2e test, generated API doc | Done. Still to do: CI/CD pipeline, Sentry/OTel, Bull Board, nightly Stripe reconciliation |

## 18. Open questions for the client

1. Platform commission %: shown on the quotation and invoice, or hidden? (Default 10 %, configurable in `/settings/platform`.)
2. Auto-release window after evidence (default 72 h) and the maximum number of revisions before a dispute (default 3).
3. The Wallet / "Add Balance": confirm it is dropped (see the e-money flag in §8.3).
4. Who pays Stripe fees: the platform, or passed on to the provider?
5. Which free-tier limits apply to which role ("1 message / 24 h")? Current placeholder: 20 messages/day and 3 assets for free customers.
6. Can a company be created by self sign-up, or only by the Super Admin (as designed and built)?
7. Do employee logins need 2FA? (Forced password change on first login is built.)
