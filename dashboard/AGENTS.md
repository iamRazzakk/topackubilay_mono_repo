# AGENTS.md

Admin dashboard for the Topackubilay app: **React 19 + Vite + TypeScript**, styled with **Tailwind CSS v4**.
It lives in `dashboard/`. Sibling folders `../App` (Flutter app) and `../backend` are separate projects; don't change them from here.

## Read first

- **[docs/FOLDER_STRUCTURE.md](docs/FOLDER_STRUCTURE.md)**: what lives in each folder, the route table, the data flow and the styling rules. Read it before adding or moving files.

## Commands

```bash
npm install
npm run dev       # http://localhost:5173
npm run build     # tsc -b + vite build; must pass
npm run lint      # oxlint; must report 0 errors
```

## Rules

- **Feature-first.** New screens go in `src/features/<feature>/` with `api/`, `hooks/`, `schemas/`, `components/`, `pages/` (see the doc above).
- **Layers:** Page → hook → feature api → `api` (`core/api/axiosClient.ts`).
  - Pages and components never call `axios` or `api` directly. They use hooks.
  - Hooks wrap TanStack Query. Query keys come from `core/constants/queryKeys.ts`. Mutations invalidate the related keys on success.
  - Feature api files return `res.data.data`, typed with `ApiResponse<T>`.
- **Routing:** add the path to `app/router/routes.ts`, then a `page(ROUTES.X, 'Tab title', () => import(...))` entry in `router.tsx` under the right guard and layout. Add a sidebar entry in `layouts/components/navConfig.ts` if needed. Navigate with `ROUTES.*` or the path helpers, never raw strings.
- **Styling:** Tailwind utilities only, with no component library, CSS modules or inline styles. Use the color tokens from `src/index.css` (`primary` #AA1C41, `success`, `warning`, `danger`, `surface`) and `slate` for neutrals. Every surface needs a `dark:` variant. Merge classes with `cn()`.
- **Reuse** `core/components/ui/*` (Field, Button, Input, Textarea, Select, Switch, ToggleGroup, DropdownMenu, Avatar, Card, Badge, Modal, Skeleton) and the shared components (BrandLogo, HeroBanner, SectionCard, DataTable, VerificationModal, RichTextEditor, PageHeader, StatCard, ConfirmDialog, Alert, Toaster, FormSkeleton, EmptyState) before writing new ones. A primitive needed by two or more features belongs in `core/components/ui/`.
- **Loading:** skeletons shaped like the content (`Skeleton`, `LoadingRegion`, `FormSkeleton`, `DataTable skeletonRows`), never a spinner on a page.
- **Naming:** descriptive names only, no single letters or abbreviations (`company`, `event`, `state`, `response`, `queryClient`). Mutations are verb + noun (`deleteCompany`).
- **Forms:** sentence-case labels, `required`/`optional` markers, "e.g." example placeholders and `hint` text (see the skill's "Form copy"). React Hook Form + Zod schema in `schemas/`, with types inferred from `z.infer`. Show API errors with `<Alert tone="danger">{getErrorMessage(error)}</Alert>`. Confirm a successful mutation with `toast.success('…')` (`core/store/toastStore`) in the hook's `onSuccess`, not with an inline success Alert.
- **State:** server data lives in TanStack Query. Only auth and UI state go in Zustand (`core/store`).
- **Env:** read env only through `core/config/env.ts`. New variables must be `VITE_`-prefixed and added to `.env.example` and `vite-env.d.ts`.
- **Imports:** use the `@/` alias for anything outside the current feature, relative imports inside it. Use `import type` for type-only imports (`verbatimModuleSyntax` is on).
- Pages are default exports (needed for lazy loading). Shared types go in `src/types/`.

## Backend contract

The real API lives in `../backend` (Node + Express). Mock mode mirrors it.

- Base URL: `VITE_API_URL` (required in production builds; local default `http://localhost:5000/api/v1`).
- Responses look like `{ success, message, data }`. Lists return `data: { items, meta: { page, limit, total, totalPages } }` and accept `?page=&limit=&search=`.
- Login returns `data: { token, refreshToken, user }`. Only `user.role` `'admin'` (platform admin, `/`) and `'company_admin'` (company panel, `/company`) may sign in. Other roles are `customer`, `technician`, `employee` (mobile app).
- Auth header: `Authorization: Bearer <token>`. On a 401 the client calls `POST /auth/refresh { refreshToken }` once (shared by all failing requests) and retries; if the server refuses it the session is cleared and the browser goes to `/login`. "Log out" calls `POST /auth/logout`.
- `user.mustChangePassword` (temporary emailed password) shows a banner and opens the account dialog for company admins.
- Company verification: the admin sees `company.verification` (both documents) and decides with `POST /companies/:id/verification/approve` or `/reject { reason }`. Technician applications are rejected with `{ reason? }`.
- Company panel endpoints live under `/company/*` (stats, work, work/:id/conversation, conversations + read + quotations, employees, verification); payouts under `/connect/*`. See `core/constants/apiEndpoints.ts`. Verification is a multipart upload.
- Realtime: Socket.IO on the API origin (`auth: { token }`, websocket only). The dashboard listens to `message:new`, `message:read`, `quotation:updated`, `conversation:updated` and emits `conversation:join` / `conversation:leave`.

**Mock mode:** with `VITE_USE_MOCK=true` no backend is needed. `core/api/mock/adapter.ts` answers every request from fake data in `core/api/mock/db.ts`; any email/password signs in (an email starting with "company" signs in as a company admin) and changes last until a reload. Realtime is off in mock mode. **Every new endpoint needs a matching route in the mock adapter.**

If the real backend changes, update the feature api files, `core/api/types.ts` and this section together.

## Keep docs in sync

When you add, rename or remove a folder, feature or route, update `docs/FOLDER_STRUCTURE.md` in the same change.

## .gitignore

Keep `.gitignore` up to date in the same change that introduces a new kind of file:

- `docs/` is local-only and must stay ignored.
- Never commit `.env` or `.env.*` (except `.env.example`).
- When you add a tool that writes build output, caches or reports (test runner, Storybook, etc.), add its pattern under the matching section.
