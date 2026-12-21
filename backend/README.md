# Belwork Backend

Node.js 22 · Express 5 · TypeScript · MongoDB · Redis · BullMQ · Nodemailer · Stripe (Connect + Billing) · Socket.IO · S3 storage · Docker.

- Architecture, data model, payments, scaling: [docs/HLD.md](docs/HLD.md)
- Every endpoint (128) + socket events: [docs/API.md](docs/API.md) (regenerate with `node scripts/generate-api-doc.mjs`)

## Run everything in Docker

```bash
cp .env.example .env          # change host ports at the bottom if 5000/27017/6379/9000 are taken
docker compose up -d --build  # api, worker, mongo (replica set), redis, storage (RustFS), mailpit
```

| URL | What |
|-----|------|
| http://localhost:5000/api/v1 | API (+ Socket.IO on the same origin) |
| http://localhost:5000/health/ready | Readiness (Mongo + Redis) |
| http://localhost:8025 | Mailpit: every email the worker sends |
| http://localhost:9001 | Storage console |

On first boot the API seeds a Super Admin from `SEED_ADMIN_EMAIL` / `SEED_ADMIN_PASSWORD` (default `admin@belwork.be` / `ChangeMe123!`, so **change it**), plus default service categories, Free/Premium packages and empty policy pages.

### Stripe (test mode)

1. Put your test keys in `.env`: `STRIPE_SECRET_KEY=sk_test_…`, `STRIPE_PUBLISHABLE_KEY=pk_test_…`.
2. `docker compose --profile stripe up -d stripe-cli`, then copy the `whsec_…` from `docker compose logs stripe-cli` into `STRIPE_WEBHOOK_SECRET` and `docker compose up -d api worker`.
3. Enable **Connect** (Express accounts, Belgium) and **Bancontact** in the Stripe dashboard.
4. Open each paid subscription package once in the dashboard and save it. That creates its Stripe Price.

Without real keys everything works except creating PaymentIntents, transfers and subscriptions (the API returns a clear error; the e2e test simulates the payment webhook).

Scale workers: `docker compose up -d --scale worker=3`.

## Run on the host (hot reload)

```bash
docker compose up -d mongo redis minio mailpit
npm install
npm run dev          # API
npm run dev:worker   # worker, second terminal
```

## Tests

| Command | What |
|---------|------|
| `npm test` | Unit tests (money/VAT maths, job state machine, HTML sanitising) |
| `npm run test:e2e` | Full marketplace flow against the running stack (≈35 steps: admin → company → employee → technician → customer → asset → chat → quotation → escrow → evidence → validate → payout → invoice → reviews → appeal → RBAC) |
| `npm run typecheck` | `tsc --noEmit` |

> Windows: run vitest from a path with an upper-case drive letter (`C:\…`). A lower-case `c:\` loads vitest twice and every suite fails with "Cannot read properties of undefined (reading 'config')".

## Layout

```
src/
  config/      env (zod, fail-fast) · logger
  infra/       mongo · seed · redis · cache · queues · mail · stripe · storage (S3) · socket + redis emitter
  models/      all Mongoose schemas (one source of truth)
  modules/     auth · users · technicians · companies · employees · uploads · catalog · settings · assets ·
               chat · quotations · jobs · payments · reviews · notifications · subscriptions · dashboard
  jobs/        BullMQ processors: email · stripe-events · payouts · notifications · scheduled
  app.ts · server.ts (API) · worker.ts (worker)
scripts/       e2e.ts · generate-api-doc.mjs
tests/         unit tests
```
