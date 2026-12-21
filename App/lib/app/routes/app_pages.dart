import 'package:get/get.dart';

import '../../features/activity/bindings/task_evidence_binding.dart';
import '../../features/activity/bindings/work_details_binding.dart';
import '../../features/activity/views/task_evidence_view.dart';
import '../../features/activity/views/work_details_view.dart';
import '../../features/agenda/bindings/task_evidence_submit_binding.dart';
import '../../features/agenda/views/task_evidence_submit_view.dart';
import '../../features/artisan/bindings/artisan_binding.dart';
import '../../features/artisan/bindings/artisan_details_binding.dart';
import '../../features/artisan/bindings/old_project_details_binding.dart';
import '../../features/artisan/views/artisan_details_view.dart';
import '../../features/artisan/views/artisan_list_view.dart';
import '../../features/artisan/views/old_project_details_view.dart';
import '../../features/auth/bindings/auth_bindings.dart';
import '../../features/auth/views/choose_role_view.dart';
import '../../features/auth/views/forgot_password_view.dart';
import '../../features/auth/views/login_view.dart';
import '../../features/auth/views/otp_view.dart';
import '../../features/auth/views/pending_approval_view.dart';
import '../../features/auth/views/register_view.dart';
import '../../features/chat/bindings/chat_binding.dart';
import '../../features/chat/views/chat_conversation_view.dart';
import '../../features/customer_profile/bindings/customer_profile_binding.dart';
import '../../features/customer_profile/views/customer_profile_view.dart';
import '../../features/error/bindings/error_binding.dart';
import '../../features/error/views/error_views.dart';
import '../../features/home/bindings/home_binding.dart';
import '../../features/home/views/categories_view.dart';
import '../../features/language/bindings/language_binding.dart';
import '../../features/language/views/language_view.dart';
import '../../features/main_nav/bindings/main_nav_binding.dart';
import '../../features/main_nav/views/main_nav_view.dart';
import '../../features/notifications/bindings/notifications_binding.dart';
import '../../features/notifications/views/notifications_view.dart';
import '../../features/planner/bindings/asset_form_binding.dart';
import '../../features/planner/views/asset_form_view.dart';
import '../../features/profile/bindings/appeal_status_binding.dart';
import '../../features/profile/bindings/delete_account_binding.dart';
import '../../features/profile/bindings/earnings_binding.dart';
import '../../features/profile/bindings/edit_profile_binding.dart';
import '../../features/profile/bindings/my_rating_binding.dart';
import '../../features/profile/bindings/password_binding.dart';
import '../../features/profile/bindings/privacy_binding.dart';
import '../../features/profile/bindings/subscription_binding.dart';
import '../../features/profile/bindings/subsidy_binding.dart';
import '../../features/profile/views/appeal_status_view.dart';
import '../../features/profile/views/delete_account_view.dart';
import '../../features/profile/views/edit_profile_view.dart';
import '../../features/profile/views/my_rating_view.dart';
import '../../features/profile/views/password_manage_view.dart';
import '../../features/profile/views/payout_history_view.dart';
import '../../features/profile/views/privacy_policies_view.dart';
import '../../features/profile/views/regional_subsidy_view.dart';
import '../../features/profile/views/subscription_view.dart';
import '../../features/splash/bindings/splash_binding.dart';
import '../../features/splash/views/splash_view.dart';
import '../middlewares/auth_middleware.dart';
import 'app_routes.dart';

/// Route → view + binding + guard.
class AppPages {
  AppPages._();

  static final _auth = [AuthMiddleware()];
  static final _guest = [GuestMiddleware()];

  static final notFoundPage = GetPage(name: Routes.NOT_FOUND, page: () => const NotFoundView(), binding: ErrorBinding());

  static final List<GetPage<dynamic>> pages = [
    GetPage(name: Routes.SPLASH, page: () => const SplashView(), binding: SplashBinding()),
    GetPage(name: Routes.LANGUAGE, page: () => const LanguageView(), binding: LanguageBinding()),
    GetPage(name: Routes.CHOOSE_ROLE, page: () => const ChooseRoleView(), binding: AuthBinding(), middlewares: _guest),
    GetPage(name: Routes.REGISTER, page: () => const RegisterView(), binding: AuthBinding(), middlewares: _guest),
    GetPage(name: Routes.LOGIN, page: () => const LoginView(), binding: AuthBinding(), middlewares: _guest),
    GetPage(name: Routes.FORGOT_PASSWORD, page: () => const ForgotPasswordView(), binding: ForgotPasswordBinding()),
    GetPage(name: Routes.OTP, page: () => const OtpView(), binding: ForgotPasswordBinding()),
    GetPage(name: Routes.PENDING_APPROVAL, page: () => const PendingApprovalView(), binding: PendingApprovalBinding(), middlewares: _auth),
    GetPage(name: Routes.MAIN, page: () => const MainNavView(), binding: MainNavBinding(), middlewares: _auth),
    GetPage(name: Routes.CATEGORIES, page: () => const CategoriesView(), binding: HomeBinding(), middlewares: _auth),
    GetPage(name: Routes.ARTISANS, page: () => const ArtisanListView(), binding: ArtisanBinding(), middlewares: _auth),
    GetPage(name: Routes.ARTISAN_DETAILS, page: () => const ArtisanDetailsView(), binding: ArtisanDetailsBinding(), middlewares: _auth),
    GetPage(
        name: Routes.OLD_PROJECT_DETAILS, page: () => const OldProjectDetailsView(), binding: OldProjectDetailsBinding(), middlewares: _auth),
    GetPage(name: Routes.ASSET_FORM, page: () => const AssetFormView(), binding: AssetFormBinding(), middlewares: _auth),
    GetPage(name: Routes.WORK_DETAILS, page: () => const WorkDetailsView(), binding: WorkDetailsBinding(), middlewares: _auth),
    GetPage(name: Routes.TASK_EVIDENCE, page: () => const TaskEvidenceView(), binding: TaskEvidenceBinding(), middlewares: _auth),
    GetPage(
        name: Routes.TECHNICIAN_EVIDENCE, page: () => const TaskEvidenceSubmitView(), binding: TaskEvidenceSubmitBinding(), middlewares: _auth),
    GetPage(name: Routes.CUSTOMER_PROFILE, page: () => const CustomerProfileView(), binding: CustomerProfileBinding(), middlewares: _auth),
    GetPage(name: Routes.CHAT_CONVERSATION, page: () => const ChatConversationView(), binding: ChatBinding(), middlewares: _auth),
    GetPage(name: Routes.NOTIFICATIONS, page: () => const NotificationsView(), binding: NotificationsBinding(), middlewares: _auth),
    GetPage(name: Routes.EDIT_PROFILE, page: () => const EditProfileView(), binding: EditProfileBinding(), middlewares: _auth),
    GetPage(name: Routes.PASSWORD_MANAGE, page: () => const PasswordManageView(), binding: PasswordBinding(), middlewares: _auth),
    GetPage(name: Routes.REGIONAL_SUBSIDY, page: () => const RegionalSubsidyView(), binding: SubsidyBinding(), middlewares: _auth),
    GetPage(name: Routes.PRIVACY_POLICIES, page: () => const PrivacyPoliciesView(), binding: PrivacyBinding()),
    GetPage(name: Routes.MY_RATING, page: () => const MyRatingView(), binding: MyRatingBinding(), middlewares: _auth),
    GetPage(name: Routes.APPEAL_STATUS, page: () => const AppealStatusView(), binding: AppealStatusBinding(), middlewares: _auth),
    GetPage(name: Routes.SUBSCRIPTION, page: () => const SubscriptionView(), binding: SubscriptionBinding(), middlewares: _auth),
    GetPage(name: Routes.EARNINGS, page: () => const PayoutHistoryView(), binding: EarningsBinding(), middlewares: _auth),
    GetPage(name: Routes.DELETE_ACCOUNT, page: () => const DeleteAccountView(), binding: DeleteAccountBinding(), middlewares: _auth),
    GetPage(name: Routes.NO_INTERNET, page: () => const NoInternetView(), binding: ErrorBinding()),
    GetPage(name: Routes.NO_DATA, page: () => const NoDataView(), binding: ErrorBinding()),
    notFoundPage,
  ];
}
