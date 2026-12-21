# Belwork — System Overview & Flow Documentation

> Source: Figma file **topackubilay-web_optimus-apps_team** → page **UI**
> Purpose: Explain how the whole system works for every role (Customer, Technician, Company, Admin), screen by screen, so developers (mobile, web, backend) can build from it.

---

## 1. What is Belwork?

Belwork ("Connecting skills, building trust") is a **home-services marketplace for Belgium**. Customers find tradespeople (plumbers, electricians, roofers, boiler/heating, etc.), get an **itemised quotation (Devis)**, pay into a **secure escrow**, and the money is only released to the technician after the customer approves the finished work.

Belgium-specific details in the design:

- **Belgian VAT rules** — 6% VAT for properties older than 10 years, 21% for newer ones (automatic "Split VAT automation").
- **CBE** (Crossroads Bank for Enterprises) document required from technicians/companies.
- **Payments**: Stripe / Bancontact.
- **Regional subsidy grants** for Flanders, Brussels, Wallonia (e.g. heat pump subsidies).
- **Languages**: English, Français, Nederlands, Allemand, Polonais, Anglais, Ukrainien, Bulgare, Arabe, Turc, Roumain, Espagnol, Italien, Portuguese.

---

## 2. Platforms & Roles

| # | Role | Platform | Short description |
|---|------|----------|-------------------|
| 1 | **Customer (User)** | Mobile app | Finds technicians, registers home assets, accepts quotes, pays escrow, approves work, reviews |
| 2 | **Independent Artisan / Technician** | Mobile app | Freelancer — finds jobs, sends quotations, does the work, submits evidence, withdraws earnings |
| 3 | **Company Artisan / Technician (Employee)** | Mobile app | Works under a company — only executes assigned jobs. Cannot sign up; logs in with a corporate email created by the company |
| 4 | **Company Admin** | Web dashboard | Manages a contractor company: sends quotations, manages employees, company verification |
| 5 | **Super Admin** | Web dashboard | Owns the platform: approves technicians/companies, reviews & appeals, subscriptions, grants, categories, costs, payouts |

All three mobile roles use the **same app** (same splash, language, sign-in screens); the role decides which home screen and navigation the user sees.

---

## 3. Common Screens (all mobile users)

### 3.1 Splash screen
- Belwork logo.

### 3.2 Error handling screens
| Screen | Purpose | Action |
|--------|---------|--------|
| No Internet Connection | Device offline | **Retry** |
| No Data Found ("Oops!") | Empty list / no result | **Go To Home** |
| 404 — "We're Unable to Find This Page" | Wrong route / deleted item | **Go To Home** |

### 3.3 Language selection
- List of 14 languages, one selected → **Next**.

### 3.4 Sign in
- Email, Password, Remember me, **Sign in**.
- "Forgot password?"
- Social login: **Continue with Google**, **Continue with Apple**.
- "Don't have an account? Sign up".

### 3.5 Select role ("Choose your role")
- Two cards: **Customer** and **Technician**.
- The selected role determines which sign-up form and which app flow follows.

### 3.6 Sign up
- **Customer**: Email, Full name, Password, Confirm password → **Create An Account**.
- **Technician**: Corporate email, Full name, Corporate VAT, **CBE security requirement** (file upload), Password, Confirm password → **Create An Account**.
  - Technician account must be **approved by Super Admin** before it becomes active (see §7.3).

---

## 4. Customer (User) Flow — Mobile

### Bottom navigation
`Home | Activity | Planner | Chat | Profile`

### 4.1 Home
- Banner: **24/7 service**.
- **Categories** (See all): Certified plumbers, Electricians, Boiler & heating, Roof & Masonry … each with "Rates from €65/hr".
- **Recommended artisans** list: name + verified badge, rating, €/hr, **Inquire Quote** button.

### 4.2 Here is all services
- Search by name/location, grid of all service categories.

### 4.3 Artisan / Technician list
- Search by name or service category.
- Cards for **individual technicians** (photo, name, category, phone, email, rating) and **companies** (e.g. BELPRO logo).
- Buttons: **Chat**, **View Profile**.

### 4.4 Technician / Company profile
- Header: avatar/logo, name, rating, In Queue, Projects Completed, Open hours (company also shows Employee count, Open hour "Always").
- Bio text.
- Chat icon (top right) → opens conversation.
- Tabs:
  - **Services** — catalogue (e.g. Plumbing *Regular* from €65/hr, Plumbing *Emergency* from €165/hr).
  - **Old Projects** — past jobs → **View details** opens *Old project details* (photos carousel, issue name, description, start/end time, status Completed, rating, review).
  - **Reviews** — list of customer reviews with stars and date.

### 4.5 Chat (Secured communication — "BelWork Chats & Devis")
- Conversation list (name + trade).
- One-to-one chat: customer explains the problem → technician replies → technician sends a **Quotation (proposal)** card inside chat:
  - Job title (e.g. Emergency Bathroom Pipe Repair & Leakage sealing)
  - Labor (4h @ €65/hr) €260, Materials €120, Parts & Seals €80
  - **Split VAT automation** (<10 YRS 21% VAT / >10 YRS 6% VAT)
  - Subtotal (Net) €460, VAT €27.60, **Grand total €487**
  - Buttons: **Accept** / **Cancel**

### 4.6 Planner (Annual inspection — asset maintenance scheduler)
Two tabs:
- **Registered Assets** — the customer's home assets (e.g. air conditioner, water tank) with urgency (High / Medium / Low), recurring tag ("Annual recur"), target inspection month, description, images.
  - **+** → **Add new asset**: Asset name, Month, Day, Level (urgency), Description, Asset images (optional) → **Register Asset**.
  - These assets become **job opportunities** visible to technicians and companies.
- **Offer** — *Proposal matrix*: offers received from technicians for an asset (name, proposal for, price e.g. €180, description, proposal date).
  - **Accept & Fund Escrow** — accepts the offer and pays into escrow.
  - **View Profile**.

### 4.7 Activity (Activity log — "Secure Mobile Escrow System")
- Filters: **All | OnProcess | Complete**.
- Each job card: title (Slate roof repair), contractor name, amount (€1,450), status, and the **escrow tracker**:
  1. Quotation Approved & Signed
  2. Deposit Paid to Mobile Escrow
  3. Task done
  4. Evidence
  5. Customer Release Validation
- Buttons:
  - **Validate** (release payment) — when task is done.
  - **See The Evidence** → *Task evidence* screen.
  - **View Invoice** (for completed jobs).

### 4.8 Task evidence (customer view)
- Photos carousel ("Completed" badge), issue name, description, time, end time, status.
- **Complete & Rate** → rating bottom sheet: "Tap the stars to rate this Contractor" + text → **Submit**. This releases escrow.
- **Revision** → bottom sheet "Input your revision" → **Submit**. Job goes back to the technician.
- **View Invoice** → *Work details* (Work document PDF): job, description, start/end time, status, technician name, labor, materials, parts, subtotal, VAT, grand total → **Download Invoice**.

### 4.9 Profile
- Avatar, name, phone, location, edit icon.
- **Wallet balance** (€1000) + **Add Balance**.
- Menu:
  - Language
  - Password (Manage your password)
  - **Regional Subsidy Tracker** (Flanders • Brussels • Wallonia)
  - Privacy (your data & security)
  - Payment methods (Stripe / Bancontact)
  - My rating (Manage rating)
  - Subscription (Manage subscription)
  - Biometric logging (fingerprint toggle)
  - Delete account
  - **Log Out**

Sub-screens:
| Screen | Fields / content |
|--------|------------------|
| Personal details (Edit) | Photo, Full name, E-mail, Address, Mobile → Save Changes |
| Password manage | Old password, New password, Confirm → Save Change |
| Regional subsidy grants | Region dropdown, Subsidy for dropdown → Search → grant cards (amount, title e.g. "Renopack – Heat Pump", "Replace fossil fuel boiler", region tag, Learn more) |
| Privacy & policies | Static text |
| Delete account | Warning → Continue → "Log in to confirm" (Gmail + Password) → Continue To Delete Account / go back |
| Review page (My rating) | Reviews given to the user; ⋮ menu → appeal reason (False Review, Abuse, Off Topic, Misleading, Policy Violation, Spam, Mistake, Other + comment) → Submit |
| Appeal statuses | Each appealed review with status **Appeal Accepted** / **Appeal Rejected** |
| Subscription | Features list, **Premium Tier €4.99/month** vs **Free Tier $0.00 (one month free)** → Join Now |

---

## 5. Independent Artisan / Technician Flow — Mobile

### Bottom navigation
`Home | Manage | Planner | Chat | Profile`

### 5.1 Sign in / Select role / Sign up
- Same as §3, choosing **Technician** and providing VAT + CBE document.
- Account waits for **Super Admin approval**.

### 5.2 Home — Opportunities along my route
- Toggle "Opportunities along my route" (on/off — receive nearby jobs).
- Filters: **All | Emergency | Annual Recur**.
- Job cards from customers' registered assets / requests: urgency, asset name, target inspection month, description, location distance (e.g. 2.8 km away), images.
- Button: **Chat & Send Quotation**.

### 5.3 Customer profile (viewed by technician)
- Customer avatar, name, rating, "Take services: 10+", bio.
- **Chat & Send Quotation**.
- Reviews of the customer (technicians can rate customers too).

### 5.4 Manage
- Header: name + Corporate VAT (BE 0876.543.210).
- **Operational controls**: Open hour, Close hour, **Dispatch zone (KM)** — how far the technician travels.
- **Catalog**: own services (Plumbing Regular / Emergency with rates) + **Add new** → *Add new Categories* popup: Service name, Price (€), Level (urgency) → **Save Categories** / Cancel.

### 5.5 Planner — Agenda slot management
- Monthly calendar (task days, selected day, free days legend).
- Job list filters **All | OnProcess | Complete**.
- Job card with escrow tracker (same 5 steps) and **End Task & Submit The Evidence**.

### 5.6 Task evidence (technician submit)
- Note, Summary ("What happened?"), Photos (optional, + Add) → **Save Report**.
- Customer is notified to validate (see §4.8).

### 5.7 Chat & Quotation
- Secured communication list → one-to-one chat.
- **Quotation** button (top right) → **Create Devis (Itemized Quotation)** popup:
  - Labor hours expected
  - Per hour (€)
  - Parts price (€)
  - Material cost (€)
  - Auto summary (labor/materials/parts)
  - Split VAT automation (<10 YRS 21% / >10 YRS 6%) — Belgian tax rule
  - Subtotal, VAT, Grand total
  - **Send Quotation** / Cancel
- After sending, the quotation card appears in chat with **Withdraw** (technician can cancel before customer accepts).

### 5.8 Profile
- Avatar, name.
- **Net earning** (€1200) and **Pending** (€800) → **Withdraw Net Earnings**.
- Open hour, Dispatch zone, In Queue.
- Categories (with Add new).
- Menu: Language, Password, Privacy, Payment methods (Stripe/Bancontact), My rating, Subscription, Biometric logging, Delete account, Log Out.
- Sub-screens: Language, Password manage, **Edit (Corporate E-mail, Full name, Corporate VAT, CBE security requirement)**, Review page + appeal, Appeal statuses, Privacy & policies, Delete account (with login confirm), Subscription (Premium/Free).

---

## 6. Company Artisan / Technician (Employee) Flow — Mobile

The employee account is **created by the Company Admin** (see §7.2). Login credentials are sent to the employee's Gmail. There is **no sign-up and no role selection** for employees.

### Bottom navigation
`Agenda | Chat | Profile`

### 6.1 Sign in
- Corporate E-mail, Password, Remember → **Sign In**.

### 6.2 Home — Assigned deployment
- Header: name + trade (e.g. Electrician).
- Week day selector (Mon 13 … Sun 19).
- Tabs:
  - **New Task** — job card: urgency, title (Water tank), date, Task ID, location, description; buttons **Map** and **Start Task**; chat icon.
  - **InProgress** — job card with escrow tracker + **End Task & Submit The Evidence**.
  - **Complete** — finished jobs with all steps checked.

### 6.3 Task evidence
- Note, Summary, Photos → **Save Report**.

### 6.4 Chat
- Secured communication list → one-to-one chat with the customer (shows quotation sent by the company).

### 6.5 Profile
- Name, company, designation; Language, Privacy, Payment methods, Biometric logging, Log out.
- No earnings/withdraw — money goes to the company.

---

## 7. Company Admin — Web Dashboard

### Sidebar
`Overview | Employee | Messages | Verification | Privacy & Policies`
Footer: Company Admin avatar + email.

### 7.1 Overview
- Stats: **Employee (100)**, **Project in queue (50)**, **Completed task this month (20)**.
- **Available work** grid (from customers' requests/assets): urgency tag, asset name, target inspection month, description, location, "Annual recur" / "Dispatch" tag.
- Button: **Chat & Send Quotation** → opens chat popup with customer → **Quotation** → *Create Devis (Itemized Quotation)* (same as §5.7) → **Send Quotation**.
- Pagination.

### 7.2 Employee
- Employee table (name, email, phone, status, actions).
- **Add employee** popup: Full name, Gmail, Mobile number, Skill, Note (optional) → Save. *"Login credentials will be sent to the employee's Gmail address upon saving."*
- **Edit employee** popup — same fields.

### 7.3 Messages (Secured communication — BelWork Chats & Devis)
- Left: list of all chats (customers/technicians).
- Right: conversation + quotation cards (with **Withdraw**), message input + Send, **Quotation** button.

### 7.4 Verification (Verify Corporate Identity)
- VAT / Tax Identification Number (include international prefix e.g. GB, US, DE).
- **Business Registration Document** — Upload Registration PDF.
- **Director / Admin ID Proof** — Upload Passport or National ID.
- **Validation Progress** panel (Compliance level %, progress bar):
  - VAT Registry Entry (50% weight)
  - Business Registration File (25% weight)
  - Director Passport Scan (25% weight)
  - Waiting for approval — "We're reviewing your submitted documents. Once verified, your account will be approved."

### 7.5 Privacy & Policies
- Static policy text.

---

## 8. Super Admin — Web Dashboard

### Sidebar
`Overview | Technician | Company | Reviews | Subscription | Grants Management | Setting | Cost Monitoring | Payout history | Privacy & Policies`

### 8.1 Overview
- **Total user** 48,294 (Customers 31.2k · Technicians 14.1k · Companies 2.9k)
- **Escrow fund** €2,847,630 (Stripe €1.9M · Bancontact €947K)
- **Pending Verifications** 93 (Technicians 53 · Companies 40)
- **Revenue overview** bar chart (Weekly / Monthly toggle).

### 8.2 Technician
- Two tabs: **Technician** and **Application**.
- *Technician list*: name, Gmail, join date, status (Active/Inactive), actions → **Active / Inactive**.
- *Application list* (pending sign-ups): status Pending, actions → **Approve / Decline / View details**.
- *View details* (Verification file): Full name, Email, Corporate VAT, **CBE Document** preview → **Reject** / **Approve**.

### 8.3 Company
- Company list: name, company email, join date, status, actions → **Active / Inactive / Edit / View CBE doc**.
- **Add Company** popup: Company name, Corporate email, Mobile number, Note (optional) → Save. Login credentials are emailed to the company.
- **Edit Company** popup — same fields.

### 8.4 Reviews (Appeals)
- Table: Appeal ID, Appellant (name + role: Technician / Company / Customer), Category (appeal reason), Review ref, Description, Actions.
- Actions: **View / Reject / Accept**.
- Result shows in the user's *Appeal statuses* screen (Accepted → review removed; Rejected → review stays).

### 8.5 Subscription
- "Membership tiers, MRR analytics, and pricing configuration".
- **Packages status** toggle (enable/disable subscriptions globally).
- Package cards (Free Tier $0.00, Premium Tier €4.99) with features, subscriber avatars, edit/delete.
- **Create Packages** / **Package Edit** popup:
  - Package Details: Package ID, Package Name, Package Price, Package For (Customer / Technician), Package Type, Duration.
  - Features: add/remove feature list.
  - **Update Plan**.

### 8.6 Grants Management (Subsidy grants)
- Grant cards: amount (€3,500 / €3,000), "Up to the subsidy", title (Renopack – Heat Pump), subtitle, region tag (Brussels / All), Learn more, edit/delete.
- **Add / Edit subsidy grants**: Subsidy Amount (€), Title, Subtitle, Learn More (URL), Category/Region (dropdown) → **Update Subsidy Grants**.
- These appear in the customer's *Regional Subsidy Tracker*.

### 8.7 Setting (Service categories)
- List of service categories with edit/delete.
- **Add / Edit Service category** popup: Service category name → Save.
- These categories appear in the apps (Home categories, technician catalogue).

### 8.8 Cost Monitoring
- **Total Cost** €48,294 broken into Hosting, DB, API, etc. (platform running costs).

### 8.9 Payout history
- Table: Technician/Company, Transaction ID, Account ID, Date & time, Status (Paid / Processing / Failed), Actions → **Resend** (retry failed payout).
- Search by name or transaction ID.

### 8.10 Privacy & Policy
- Rich-text editor → **Update**. Content appears on all apps' Privacy screens.

---

## 9. End-to-End Job Lifecycle

```
CUSTOMER                         TECHNICIAN / COMPANY                SUPER ADMIN
────────                         ────────────────────                ───────────
Register asset / request job ──► Sees it in Home "Opportunities"
or find technician & Chat          or Dashboard "Available work"
                                         │
                                  Chat & Send Quotation (Devis)
                                  (labor + parts + materials + VAT)
                                         │
Accept quotation  ◄──────────────────────┘
(Accept & Fund Escrow)
Pay via Stripe / Bancontact ──────────────────────────────────────► Money held in ESCROW
                                         │
                                  (Company: assigns to employee)
                                  Employee/technician: Start Task
                                  End Task & Submit Evidence
                                  (note, summary, photos)
                                         │
See the evidence ◄───────────────────────┘
   ├── Revision → back to technician (repeat)
   └── Complete & Rate (Validate) ────────────────────────────────► Escrow released
                                                                     Payout to technician /
                                  Net earning ↑ → Withdraw ◄──────── company (Payout history)
Download invoice
Both sides review each other ───► Appeal unfair review ───────────► Accept / Reject appeal
```

### Escrow / job status model (suggested)
| Step | Status | Triggered by |
|------|--------|--------------|
| 1 | `QUOTATION_SENT` | Technician/Company sends Devis |
| 2 | `QUOTATION_ACCEPTED` | Customer accepts |
| 3 | `ESCROW_FUNDED` | Customer payment success |
| 4 | `IN_PROGRESS` | Technician/employee Start Task |
| 5 | `EVIDENCE_SUBMITTED` | End Task & Submit Evidence |
| 5b | `REVISION_REQUESTED` | Customer requests revision → back to 4 |
| 6 | `COMPLETED` | Customer Complete & Rate / Validate |
| 7 | `PAID_OUT` | Payout to technician/company |
| — | `WITHDRAWN` / `CANCELLED` | Technician withdraws quote / customer cancels |

---

## 10. Account & Verification Lifecycle

| Account type | Created by | Verification | Activated by |
|--------------|-----------|--------------|--------------|
| Customer | Self sign-up (email / Google / Apple) | None | Automatic |
| Independent Technician | Self sign-up | VAT + CBE document | Super Admin (Technician → Application → Approve) |
| Company | Super Admin (Add Company) | VAT + registration PDF + director ID (Company dashboard → Verification) | Super Admin |
| Company Employee | Company Admin (Add employee) | None — credentials emailed | Automatic, controlled by company |

Super Admin can set any technician/company **Active / Inactive** at any time.

---

## 11. Money Flow

1. **Customer wallet** — "Add Balance" (top-up) and payments via Stripe / Bancontact.
2. **Escrow** — on quotation acceptance, the grand total is held by the platform (shown on Super Admin overview as Escrow fund).
3. **Release** — when the customer validates the job.
4. **Technician earnings** — Net earning (available) and Pending (still in escrow) → **Withdraw Net Earnings**.
5. **Company jobs** — payment goes to the company, not the employee.
6. **Payout tracking** — Super Admin → Payout history (Paid / Processing / Failed, Resend).
7. **Platform revenue** — subscriptions (Premium €4.99/month) and possibly commission (revenue chart on Overview).

---

## 12. Feature Matrix by Role

| Feature | Customer | Independent Tech | Company Employee | Company Admin | Super Admin |
|---------|:-------:|:----------------:|:----------------:|:-------------:|:-----------:|
| Sign up | ✅ | ✅ | ❌ | ❌ | ❌ |
| Browse technicians/companies | ✅ | — | — | — | ✅ (lists) |
| Register home assets (Planner) | ✅ | — | — | — | — |
| See job opportunities | — | ✅ | — | ✅ | — |
| Chat | ✅ | ✅ | ✅ | ✅ | — |
| Send quotation (Devis) | — | ✅ | — | ✅ | — |
| Accept quotation / fund escrow | ✅ | — | — | — | — |
| Execute task & submit evidence | — | ✅ | ✅ | — | — |
| Validate / request revision | ✅ | — | — | — | — |
| Download invoice | ✅ | — | — | — | — |
| Withdraw earnings | — | ✅ | — | — (not designed) | — |
| Manage service catalogue | — | ✅ | — | — | ✅ (categories) |
| Manage employees | — | — | — | ✅ | — |
| Company verification | — | — | — | ✅ (submit) | ✅ (approve) |
| Approve technicians | — | — | — | — | ✅ |
| Review & appeal | ✅ | ✅ | — | — | ✅ (decide) |
| Subscription | ✅ | ✅ | — | — | ✅ (configure) |
| Subsidy grants | ✅ (view) | — | — | — | ✅ (manage) |
| Payout / cost monitoring | — | — | — | — | ✅ |
| Privacy policy | view | view | view | view | edit |

---

## 13. Missing Flows & Open Questions (ask the designer/client)

1. **Job assignment to employees** — no screen shows how the Company Admin assigns a job to an employee (employee app shows "Assigned deployment" but the assigning UI is missing).
2. **Company earnings / withdraw** — Company Admin dashboard has no wallet, earnings or withdraw screen.
3. **Disputes & refunds** — what happens if the customer never validates, or keeps requesting revisions? No auto-release timer or refund flow.
4. **Platform commission** — the fee taken from each job isn't shown in the quotation or invoice.
5. **Notifications** — no notification screen in any app.
6. **Forgot password / OTP verification** — link exists, screens not designed.
7. **Customer payment screen** — "Accept & Fund Escrow" / "Add Balance" — the actual payment (Stripe/Bancontact) screen isn't designed.
8. **Map** — the "Map" button on employee tasks and "Opportunities along my route" need map screens.
9. **Subscription limits** — free tier says "1 message per 24 hours, 1 call per 24 hours" — need to confirm which role it applies to.
10. **Company Admin reviews** — companies can't see their own reviews in the dashboard.

### Design inconsistencies to fix
- Super Admin sidebar footer says **"Company Admin"**.
- Super Admin **Company** and **Reviews** tables are titled **"Technician list"**.
- Last three Super Admin frames (Cost Monitoring, Payout history, Privacy) are all named **"Dashboard-Cost Monitoring"**.
- Delete account screen says **"Selamlove"** account; privacy text mentions **"Privadii"** (copied from other projects).
- Customer subscription shows **$0.00** while other prices are in **€**.
- Typos: "Splas screens", "Appeal statues", "Dashboard-Chat-Qyitation", "Verificatio file", "sytem overview", "Statas".

---

## 14. Screen Inventory (Figma frame names)

**Common:** Splash screen · No Internet · No Data found · 404 · Language · Sign in · Select role · Sign up

**Customer:** Home · Here is all services · Artisan/Technician list · Profile-Services · Profile-Old projects · Old projects details · Profile-Reviews · Profile-company · Activity · See the evidence · Work document PDF design · Revision · Review (rating) · Planner-Registered Assets · Planner-Offer · Planner-Add Inspection · Planner-Chat · Planner-Chat with quotation · Profile · Profile-Edit · Profile-Password manage · Profile-Regional subsidy grants · Privacy & polices · Delete account (2) · Review page + appeal · Appeal statues · Premium/Subscription

**Independent Technician:** Sign in · Select role · Sign up (with CBE) · Home · Customer profile · Manage · Add categories · Planner · Task evidence · Chat · Chat-Chat with one person (3: chat, create Devis, sent quotation) · Profile · Language · Profile-Password manage · Profile-Edit · Review page + appeal · Appeal statues · Privacy & polices (3) · Premium

**Company Employee:** Sign in · Home-New task · Home-InProgress · Task evidence · Home-Complete · Chat · Chat-Chat with one person · Profile · Privacy

**Company Admin dashboard:** Overview · Chat · Quotation · Chat-Quotation · Employee · Add employee · Edit employee · Messages · Verification · Privacy & Policies (2)

**Super Admin dashboard:** Overview · Technician · Technician (Application) · Technician-Verification file · Company · ADD-Company · Edit-Company · Reviews · Subscription · Subscription-Package Add · Subscription-Package Edit · Grants Management · Add subsidy grants · Edit subsidy grants · Setting · Add Service category · Edit Service category · Cost Monitoring · Payout history · Privacy & Policy
