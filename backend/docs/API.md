# Belwork API reference

> Generated from the route files by `node scripts/generate-api-doc.mjs`. Do not edit by hand.
> Conventions (envelope, pagination, auth, errors, idempotency): see [HLD.md §4](HLD.md#4-api-conventions-the-contract-with-both-clients).

Base URL: `http://localhost:5000/api/v1` · Auth: `Authorization: Bearer <token>` · Money in euros · 144 endpoints

"Access" is the router-level guard; services add ownership / tenant checks on top (a customer only sees their own jobs, a company admin only their company).

## auth

| Method | Path | Access | Source |
|---|---|---|---|
| POST | `/api/v1/auth/register` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/login` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/google` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/apple` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/refresh` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/logout` | signed in | auth/auth.routes.ts |
| POST | `/api/v1/auth/forgot-password` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/reset-password` | public | auth/auth.routes.ts |
| POST | `/api/v1/auth/change-password` | signed in | auth/auth.routes.ts |

## profile

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/profile` | signed in | users/profile.routes.ts |
| PATCH | `/api/v1/profile` | signed in | users/profile.routes.ts |
| DELETE | `/api/v1/profile` | signed in | users/profile.routes.ts |

## users

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/users` | admin | users/users.routes.ts |
| GET | `/api/v1/users/:id` | admin | users/users.routes.ts |
| PATCH | `/api/v1/users/:id/status` | admin | users/users.routes.ts |
| DELETE | `/api/v1/users/:id` | admin | users/users.routes.ts |

## technicians

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/technicians/me` | signed in | technicians/technicians.routes.ts |
| PATCH | `/api/v1/technicians/me/operations` | signed in | technicians/technicians.routes.ts |
| PUT | `/api/v1/technicians/me/categories` | signed in | technicians/technicians.routes.ts |
| PATCH | `/api/v1/technicians/me/categories` | signed in | technicians/technicians.routes.ts |
| POST | `/api/v1/technicians/me/services` | signed in | technicians/technicians.routes.ts |
| PATCH | `/api/v1/technicians/me/services/:serviceId` | signed in | technicians/technicians.routes.ts |
| DELETE | `/api/v1/technicians/me/services/:serviceId` | signed in | technicians/technicians.routes.ts |
| PATCH | `/api/v1/technicians/me/verification` | signed in | technicians/technicians.routes.ts |
| GET | `/api/v1/technicians/applications` | signed in | technicians/technicians.routes.ts |
| POST | `/api/v1/technicians/applications/:id/approve` | signed in | technicians/technicians.routes.ts |
| POST | `/api/v1/technicians/applications/:id/reject` | signed in | technicians/technicians.routes.ts |
| GET | `/api/v1/technicians` | signed in | technicians/technicians.routes.ts |
| GET | `/api/v1/technicians/:id` | signed in | technicians/technicians.routes.ts |

## artisans

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/artisans` | signed in | technicians/artisans.routes.ts |
| GET | `/api/v1/artisans/:type/:id/projects` | signed in | technicians/artisans.routes.ts |
| GET | `/api/v1/artisans/:type/:id` | signed in | technicians/artisans.routes.ts |

## companies

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/companies` | admin | companies/companies.routes.ts |
| POST | `/api/v1/companies` | admin | companies/companies.routes.ts |
| GET | `/api/v1/companies/:id` | admin | companies/companies.routes.ts |
| PATCH | `/api/v1/companies/:id` | admin | companies/companies.routes.ts |
| PATCH | `/api/v1/companies/:id/status` | admin | companies/companies.routes.ts |
| DELETE | `/api/v1/companies/:id` | admin | companies/companies.routes.ts |
| POST | `/api/v1/companies/:id/verification/approve` | admin | companies/companies.routes.ts |
| POST | `/api/v1/companies/:id/verification/reject` | admin | companies/companies.routes.ts |

## company/profile

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/company/profile` | company_admin | companies/companyProfile.routes.ts |
| PATCH | `/api/v1/company/profile` | company_admin | companies/companyProfile.routes.ts |

## company/employees

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/company/employees` | company_admin | employees/employees.routes.ts |
| GET | `/api/v1/company/employees/options` | company_admin | employees/employees.routes.ts |
| POST | `/api/v1/company/employees` | company_admin | employees/employees.routes.ts |
| PATCH | `/api/v1/company/employees/:id` | company_admin | employees/employees.routes.ts |
| PATCH | `/api/v1/company/employees/:id/status` | company_admin | employees/employees.routes.ts |
| DELETE | `/api/v1/company/employees/:id` | company_admin | employees/employees.routes.ts |

## company/verification

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/company/verification` | company_admin | companies/verification.routes.ts |
| POST | `/api/v1/company/verification` | company_admin | companies/verification.routes.ts |

## company/work

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/company/work` | company_admin | assets/companyWork.routes.ts |
| POST | `/api/v1/company/work/:assetId/conversation` | company_admin | assets/companyWork.routes.ts |

## company/conversations

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/company/conversations` | company_admin | chat/companyConversations.routes.ts |
| GET | `/api/v1/company/conversations/:id/messages` | company_admin | chat/companyConversations.routes.ts |
| POST | `/api/v1/company/conversations/:id/messages` | company_admin | chat/companyConversations.routes.ts |
| POST | `/api/v1/company/conversations/:id/quotations` | company_admin | chat/companyConversations.routes.ts |
| POST | `/api/v1/company/conversations/:id/quotations/:quotationId/withdraw` | company_admin | chat/companyConversations.routes.ts |
| POST | `/api/v1/company/conversations/:id/read` | company_admin | chat/companyConversations.routes.ts |

## company/stats

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/company/stats` | company_admin | jobs/companyStats.routes.ts |

## uploads

| Method | Path | Access | Source |
|---|---|---|---|
| POST | `/api/v1/uploads/presign` | signed in | uploads/uploads.routes.ts |
| GET | `/api/v1/uploads/url` | signed in | uploads/uploads.routes.ts |

## service-categories

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/service-categories` | public | catalog/serviceCategories.routes.ts |
| POST | `/api/v1/service-categories` | admin | catalog/serviceCategories.routes.ts |
| PATCH | `/api/v1/service-categories/:id` | admin | catalog/serviceCategories.routes.ts |
| DELETE | `/api/v1/service-categories/:id` | admin | catalog/serviceCategories.routes.ts |

## grants

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/grants` | signed in | catalog/grants.routes.ts |
| POST | `/api/v1/grants` | admin | catalog/grants.routes.ts |
| PATCH | `/api/v1/grants/:id` | admin | catalog/grants.routes.ts |
| DELETE | `/api/v1/grants/:id` | admin | catalog/grants.routes.ts |

## settings

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/settings/content/:type` | public | settings/settings.routes.ts |
| PUT | `/api/v1/settings/content/:type` | admin | settings/settings.routes.ts |
| GET | `/api/v1/settings/platform` | admin | settings/settings.routes.ts |
| PATCH | `/api/v1/settings/platform` | admin | settings/settings.routes.ts |

## assets

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/assets` | customer | assets/assets.routes.ts |
| POST | `/api/v1/assets` | customer | assets/assets.routes.ts |
| GET | `/api/v1/assets/:id` | customer | assets/assets.routes.ts |
| PATCH | `/api/v1/assets/:id` | customer | assets/assets.routes.ts |
| DELETE | `/api/v1/assets/:id` | customer | assets/assets.routes.ts |
| GET | `/api/v1/assets/:id/offers` | customer | assets/assets.routes.ts |

## opportunities

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/opportunities` | technician, company_admin | assets/opportunities.routes.ts |

## conversations

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/conversations` | customer, technician, company_admin, employee | chat/conversations.routes.ts |
| POST | `/api/v1/conversations` | customer, technician, company_admin, employee | chat/conversations.routes.ts |
| GET | `/api/v1/conversations/:id` | customer, technician, company_admin, employee | chat/conversations.routes.ts |
| GET | `/api/v1/conversations/:id/messages` | customer, technician, company_admin, employee | chat/conversations.routes.ts |
| POST | `/api/v1/conversations/:id/messages` | customer, technician, company_admin, employee | chat/conversations.routes.ts |
| POST | `/api/v1/conversations/:id/read` | customer, technician, company_admin, employee | chat/conversations.routes.ts |
| POST | `/api/v1/conversations/:id/quotations` | customer, technician, company_admin, employee | chat/conversations.routes.ts |

## quotations

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/quotations` | signed in | quotations/quotations.routes.ts |
| GET | `/api/v1/quotations/:id` | signed in | quotations/quotations.routes.ts |
| POST | `/api/v1/quotations/:id/withdraw` | signed in | quotations/quotations.routes.ts |
| POST | `/api/v1/quotations/:id/accept` | customer | jobs/quotationDecision.routes.ts |
| POST | `/api/v1/quotations/:id/decline` | customer | jobs/quotationDecision.routes.ts |

## jobs

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/jobs` | signed in | jobs/jobs.routes.ts |
| GET | `/api/v1/jobs/admin/list` | admin | jobs/jobs.routes.ts |
| GET | `/api/v1/jobs/:id` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/payment` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/cancel` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/assign` | company_admin | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/start` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/evidence` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/revision` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/validate` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/dispute` | signed in | jobs/jobs.routes.ts |
| POST | `/api/v1/jobs/:id/resolve` | admin | jobs/jobs.routes.ts |
| GET | `/api/v1/jobs/:id/invoice` | signed in | jobs/jobs.routes.ts |

## connect

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/connect/return` | public | payments/connectReturn.routes.ts |
| POST | `/api/v1/connect/onboarding-link` | technician, company_admin | payments/connect.routes.ts |
| GET | `/api/v1/connect/status` | technician, company_admin | payments/connect.routes.ts |
| POST | `/api/v1/connect/dashboard-link` | technician, company_admin | payments/connect.routes.ts |

## earnings

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/earnings/summary` | technician, company_admin | payments/earnings.routes.ts |
| GET | `/api/v1/earnings/payouts` | technician, company_admin | payments/earnings.routes.ts |
| POST | `/api/v1/earnings/withdraw` | technician, company_admin | payments/earnings.routes.ts |

## payouts

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/payouts` | admin | payments/payouts.routes.ts |
| POST | `/api/v1/payouts/:id/retry` | admin | payments/payouts.routes.ts |

## subscriptions

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/subscriptions/packages` | signed in | subscriptions/subscriptions.routes.ts |
| POST | `/api/v1/subscriptions/packages` | admin | subscriptions/subscriptions.routes.ts |
| PATCH | `/api/v1/subscriptions/packages/:id` | admin | subscriptions/subscriptions.routes.ts |
| DELETE | `/api/v1/subscriptions/packages/:id` | admin | subscriptions/subscriptions.routes.ts |
| GET | `/api/v1/subscriptions/subscribers` | admin | subscriptions/subscriptions.routes.ts |
| GET | `/api/v1/subscriptions/subscribers/:id` | admin | subscriptions/subscriptions.routes.ts |
| GET | `/api/v1/subscriptions/settings` | signed in | subscriptions/subscriptions.routes.ts |
| PATCH | `/api/v1/subscriptions/settings` | admin | subscriptions/subscriptions.routes.ts |
| GET | `/api/v1/subscriptions/me` | ...subscriberRoles | subscriptions/subscriptions.routes.ts |
| POST | `/api/v1/subscriptions/checkout` | ...subscriberRoles | subscriptions/subscriptions.routes.ts |
| POST | `/api/v1/subscriptions/checkout-session` | ...subscriberRoles | subscriptions/subscriptions.routes.ts |
| POST | `/api/v1/subscriptions/cancel` | ...subscriberRoles | subscriptions/subscriptions.routes.ts |
| POST | `/api/v1/subscriptions/portal` | ...subscriberRoles | subscriptions/subscriptions.routes.ts |

## reviews

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/reviews/me` | signed in | reviews/reviews.routes.ts |
| GET | `/api/v1/reviews/appeals/me` | signed in | reviews/reviews.routes.ts |
| GET | `/api/v1/reviews/appeals` | admin | reviews/reviews.routes.ts |
| POST | `/api/v1/reviews/appeals/:id/resolve` | admin | reviews/reviews.routes.ts |
| GET | `/api/v1/reviews` | signed in | reviews/reviews.routes.ts |
| POST | `/api/v1/reviews` | customer, technician, company_admin | reviews/reviews.routes.ts |
| POST | `/api/v1/reviews/:id/appeal` | customer, technician, company_admin | reviews/reviews.routes.ts |

## notifications

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/notifications` | signed in | notifications/notifications.routes.ts |
| POST | `/api/v1/notifications/read` | signed in | notifications/notifications.routes.ts |
| DELETE | `/api/v1/notifications/:id` | signed in | notifications/notifications.routes.ts |

## devices

| Method | Path | Access | Source |
|---|---|---|---|
| POST | `/api/v1/devices` | signed in | notifications/devices.routes.ts |
| DELETE | `/api/v1/devices/:token` | signed in | notifications/devices.routes.ts |

## dashboard

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/dashboard/stats` | admin | dashboard/dashboard.routes.ts |
| GET | `/api/v1/dashboard/revenue` | admin | dashboard/dashboard.routes.ts |

## costs

| Method | Path | Access | Source |
|---|---|---|---|
| GET | `/api/v1/costs/summary` | admin | dashboard/costs.routes.ts |
| PUT | `/api/v1/costs/summary` | admin | dashboard/costs.routes.ts |

## webhooks

| Method | Path | Access | Source |
|---|---|---|---|
| POST | `/api/v1/webhooks/stripe` | public | payments/webhook.routes.ts |

## Realtime (Socket.IO, same origin)

Connect with `io(origin, { auth: { token }, transports: ['websocket'] })`.

| Direction | Event | Payload |
|---|---|---|
| client → server | `conversation:join` / `conversation:leave` | `{ conversationId }`, ack `{ ok }` |
| client → server | `conversation:typing` | `{ conversationId, isTyping }` |
| server → client | `message:new` | `{ conversationId, message }` |
| server → client | `message:read` | `{ conversationId, side, readAt }` |
| server → client | `quotation:updated` | `{ conversationId, quotation }` |
| server → client | `job:updated` | job |
| server → client | `notification:new` | `{ id, type, title, body, data, createdAt }` |
| server → client | `conversation:typing` | `{ conversationId, userId, isTyping }` |
