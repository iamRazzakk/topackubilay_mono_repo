// Route names mirror the GetX convention (Routes.LOGIN).
// ignore_for_file: constant_identifier_names

/// Every route name in the app. Pages are wired in `app_pages.dart`.
abstract class Routes {
  Routes._();

  static const SPLASH = '/splash';
  static const LANGUAGE = '/language';
  static const CHOOSE_ROLE = '/choose-role';
  static const REGISTER = '/register';
  static const LOGIN = '/login';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const OTP = '/otp';
  static const PENDING_APPROVAL = '/pending-approval';
  static const MAIN = '/main';
  static const CATEGORIES = '/categories';
  static const ARTISANS = '/artisans';
  static const ARTISAN_DETAILS = '/artisan-details';
  static const OLD_PROJECT_DETAILS = '/old-project-details';
  static const ASSET_FORM = '/asset-form';
  static const WORK_DETAILS = '/work-details';
  static const TASK_EVIDENCE = '/task-evidence';
  static const TECHNICIAN_EVIDENCE = '/technician-evidence';
  static const CUSTOMER_PROFILE = '/customer-profile';
  static const CHAT_CONVERSATION = '/chat-conversation';
  static const NOTIFICATIONS = '/notifications';
  static const EDIT_PROFILE = '/edit-profile';
  static const PASSWORD_MANAGE = '/password-manage';
  static const REGIONAL_SUBSIDY = '/regional-subsidy';
  static const PRIVACY_POLICIES = '/privacy-policies';
  static const MY_RATING = '/my-rating';
  static const APPEAL_STATUS = '/appeal-status';
  static const SUBSCRIPTION = '/subscription';
  static const EARNINGS = '/earnings';
  static const DELETE_ACCOUNT = '/delete-account';
  static const NO_INTERNET = '/no-internet';
  static const NO_DATA = '/no-data';
  static const NOT_FOUND = '/not-found';
}
