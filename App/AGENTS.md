# AGENTS.md

Flutter mobile app (Android + iOS) using **GetX** for state management, routing and dependency injection.
It lives in `App/`. Sibling folders `../backend` and `../dashboard` are separate projects; don't change them from here.

## Read first

- **[docs/FOLDER_STRUCTURE.md](docs/FOLDER_STRUCTURE.md)**: what lives in each folder, the route table and the data flow. Read it before adding or moving files.
- **[docs/Belwork_System_Flow.md](docs/Belwork_System_Flow.md)**: System overview, screen inventory, and role-based mobile app user flows (Customer, Independent Technician, Company Employee). Note: Ignore web dashboard sections (§7 & §8) as dashboard lives in sibling folders.

## Commands

```bash
flutter pub get
flutter analyze      # must report "No issues found!"
flutter test
flutter run
```

## Rules

- **Architecture:** read [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) before adding a feature.
- **Feature-first.** New screens go in `lib/features/<feature>/` with `bindings/`, `controllers/`, `views/` (plus `widgets/` and feature-only `models/` when needed).
- **Repositories are shared** and live in `lib/data/repositories/` (one per backend module: auth, profile, job, chat, ...). A feature binding `Get.lazyPut`s the repositories it needs with `fenix: true`. Don't create per-feature repository folders.
- **Layers:** View → Controller → Repository → `ApiClient`.
  - Views extend `GetView<XController>`, contain UI only, and react with `Obx`.
  - Controllers hold state (`.obs`) and logic. They never call `ApiClient` or Dio directly.
  - Repositories make every API call and map JSON to models.
- **Routing:** add the name to `lib/app/routes/app_routes.dart` and a `GetPage` (with a binding) to `app_pages.dart`. Navigate with `Get.toNamed(Routes.X)`, never with raw strings or `Navigator`. Protected screens get `middlewares: [AuthMiddleware()]`.
- **DI:** register dependencies in the feature's binding with `Get.lazyPut`. Global singletons are `GetxService`s in `InitialBinding` (`permanent: true`).
- **No hardcoded values:** endpoints go in `core/constants/api_endpoints.dart`, colors in `app_colors.dart`, asset paths in `app_assets.dart`, storage keys in `storage_keys.dart`.
- **Storage:** use `StorageService`, not `GetStorage` directly (the theme toggle in settings is the only exception).
- **Lists:** paginated lists use `PagedList<T>` (`core/utils/paged_list.dart`); single-object screens use `ViewState.run`.
- **Reuse** the widgets in `core/widgets/` (`AppButton`, `AppTextField`, `AppLoader`, `AppNetworkImage`, `EmptyState`) and `Helpers.showError/showSuccess` for feedback.
- Shared models go in `lib/data/models/`. Models used by one feature stay in that feature's `models/`.
- Dispose `TextEditingController`s and `PageController`s in the controller's `onClose`.
- Use the `flutter_screenutil` units (`.w`, `.h`, `.sp`, `.r`) for sizes.
- **Form Validation & Best Practices (MANDATORY)**:
  - **Form Keys:** Every user input screen (Login, Sign Up, Edit Profile, Password Manage, Add Asset, Add Category, Create Devis, Task Evidence) MUST use a `GlobalKey<FormState>()` in the controller and wrap form fields inside a `Form` widget with `autovalidateMode: AutovalidateMode.onUserInteraction`.
  - **Validation Functions:** Move all field validation rules (Email, Password length/strength, Full Name, Corporate VAT, Confirm Password match) into the Controller as reusable methods (`validateEmail`, `validatePassword`, `validateFullName`, etc.).
  - **Required Fields:** All required text fields and file pickers (e.g. CBE Security Requirement document for Technicians) MUST be validated before submission (`if (formKey.currentState!.validate())`). If any required document or field is missing, display clear error text or a top/bottom alert snackbar.
  - **Clean Input Formatting:** Pass proper `TextInputType` (`emailAddress`, `number`, `phone`) to `AppTextField`.
- **UI Loading States & User Psychology (MANDATORY)**:
  - **Page-Level Initial Fetching ➔ ALWAYS use Shimmer Skeletons (`AppShimmer` / `SkeletonBox`)**:
    - **Home Page (`HomeView`)**: Shimmer for SOS banner, category grid cards, and recommended artisan cards.
    - **Categories Page (`CategoriesView`)**: Shimmer for 2-column service category grid matching `CategoryCard` dimensions (`176x182`).
    - **Artisans List Page (`ArtisanListView`)**: Shimmer for artisan detail list cards.
    - **Artisan Details Page (`ArtisanDetailsView`)**: Shimmer for profile header, stats, and tab content cards.
    - **Activity Log Page (`ActivityView`)**: Shimmer for activity log cards and milestone steppers (`368x424`).
    - **Planner Page (`PlannerView`)**: Shimmer for registered asset cards and image carousels.
    - **Work / Task Details Page (`WorkDetailsView` / `TaskEvidenceView`)**: Shimmer for detail rows and image sliders.
    - **Rule**: Skeleton placeholders MUST visually mirror the target layout structure to prevent layout shifts (CLS) and maximize perceived speed. NEVER use a full-page spinner for page data loading.
  - **User-Initiated Actions ➔ ALWAYS use Action Loaders (`AppLoader` / `CircularProgressIndicator`)**:
    - **Form Submissions & Button Clicks**: Use button loading state `AppButton(isLoading: true)` for Sign In, Create Account, Complete & Rate submit, Revision submit, and Download Invoice.
    - **OTP Verification & Dialog/Sheet Submissions**: Use small centered spinner (`AppLoader`).

## Backend contract

The real API lives in `../backend` (Express). Full endpoint list: `../backend/docs/API.md`.

- Base URL: `AppConfig.apiBaseUrl` (`--dart-define=API_BASE_URL=...`; defaults to `http://10.0.2.2:5000/api/v1` on the Android emulator, `http://localhost:5000/api/v1` elsewhere).
- Envelope: `{ success, message, data }`; errors add `errors: [{ field, message }]` → `ApiException.fieldErrors`.
- Lists: `data: { items, meta: { page, limit, total, totalPages } }` (`Paginated<T>`); chat messages use `data: { items, nextCursor }` (`CursorPage<T>`).
- Auth: `data: { token, refreshToken, user }`. `ApiInterceptor` adds `Authorization: Bearer <token>`, refreshes once on 401 (single-flight) and retries; if the refresh fails, `SessionService` clears the session and opens `/login`.
- Money-moving POSTs (accept quotation, pay, validate, withdraw) send `Idempotency-Key` (`ApiClient.newIdempotencyKey()`, one per user action).
- Amounts are euros (numbers). Totals, VAT and commission are always computed by the server; the app only displays them.

## Testing

- `flutter test` must pass before a change is done. Layout: `test/helpers/` (fixtures, `FakeHttpAdapter`, mocktail mocks), `test/core/`, `test/data/models/`, `test/features/<feature>/`.
- Model tests parse **real backend responses** in `test/fixtures/`. Re-capture them with the backend running: `node tool/capture_fixtures.mjs`.
- Repository tests go through `ApiClient(storage, httpAdapter: FakeHttpAdapter(...))`; controller tests mock repositories with mocktail.

## Keep docs in sync

When you add, rename or remove a folder, feature or route, update `docs/FOLDER_STRUCTURE.md` in the same change.

## .gitignore

Keep `.gitignore` up to date in the same change that introduces a new kind of file:

- `docs/` is local-only and must stay ignored.
- Never commit secrets: `.env*` (except `.env.example`), keystores (`*.jks`, `*.keystore`, `android/key.properties`), iOS certificates and provisioning profiles, or `secrets.dart`.
- When you add a tool or package that writes generated output, caches or local config (codegen output, Firebase config, build reports), add its pattern under the matching section of `.gitignore`.
- Platform rules live in `android/.gitignore` and `ios/.gitignore`. Edit those for platform-only paths.
