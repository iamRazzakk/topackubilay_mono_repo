/// Every backend path, relative to `AppConfig.apiBaseUrl`. Full list: ../backend/docs/API.md
class ApiEndpoints {
  ApiEndpoints._();

  // auth
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String google = '/auth/google';
  static const String apple = '/auth/apple';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String changePassword = '/auth/change-password';

  // profile
  static const String profile = '/profile';

  // uploads
  static const String uploadPresign = '/uploads/presign';
  static const String uploadUrl = '/uploads/url';

  // catalog / content
  static const String serviceCategories = '/service-categories';
  static const String grants = '/grants';
  static String siteContent(String type) => '/settings/content/$type';

  // technician (self)
  static const String technicianMe = '/technicians/me';
  static const String technicianOperations = '/technicians/me/operations';
  static const String technicianCategories = '/technicians/me/categories';
  static const String technicianServices = '/technicians/me/services';
  static String technicianService(String id) => '/technicians/me/services/$id';
  static const String technicianVerification = '/technicians/me/verification';

  // artisans directory (technicians + companies)
  static const String artisans = '/artisans';
  static String artisan(String type, String id) => '/artisans/$type/$id';
  static String artisanProjects(String type, String id) => '/artisans/$type/$id/projects';

  // customer assets (planner)
  static const String assets = '/assets';
  static String asset(String id) => '/assets/$id';
  static String assetOffers(String id) => '/assets/$id/offers';

  // technician opportunities
  static const String opportunities = '/opportunities';

  // chat
  static const String conversations = '/conversations';
  static String conversation(String id) => '/conversations/$id';
  static String conversationMessages(String id) => '/conversations/$id/messages';
  static String conversationRead(String id) => '/conversations/$id/read';
  static String conversationQuotations(String id) => '/conversations/$id/quotations';

  // quotations
  static const String quotations = '/quotations';
  static String quotation(String id) => '/quotations/$id';
  static String quotationWithdraw(String id) => '/quotations/$id/withdraw';
  static String quotationAccept(String id) => '/quotations/$id/accept';
  static String quotationDecline(String id) => '/quotations/$id/decline';

  // jobs
  static const String jobs = '/jobs';
  static String job(String id) => '/jobs/$id';
  static String jobPayment(String id) => '/jobs/$id/payment';
  static String jobCancel(String id) => '/jobs/$id/cancel';
  static String jobStart(String id) => '/jobs/$id/start';
  static String jobEvidence(String id) => '/jobs/$id/evidence';
  static String jobRevision(String id) => '/jobs/$id/revision';
  static String jobValidate(String id) => '/jobs/$id/validate';
  static String jobDispute(String id) => '/jobs/$id/dispute';
  static String jobInvoice(String id) => '/jobs/$id/invoice';

  // payouts (technician)
  static const String connectOnboarding = '/connect/onboarding-link';
  static const String connectStatus = '/connect/status';
  static const String connectDashboard = '/connect/dashboard-link';
  static const String earningsSummary = '/earnings/summary';
  static const String earningsPayouts = '/earnings/payouts';
  static const String earningsWithdraw = '/earnings/withdraw';

  // subscriptions
  static const String subscriptionPackages = '/subscriptions/packages';
  static const String subscriptionSettings = '/subscriptions/settings';
  static const String subscriptionMe = '/subscriptions/me';
  static const String subscriptionCheckout = '/subscriptions/checkout';
  static const String subscriptionCancel = '/subscriptions/cancel';

  // reviews
  static const String reviews = '/reviews';
  static const String myReviews = '/reviews/me';
  static const String myAppeals = '/reviews/appeals/me';
  static String reviewAppeal(String id) => '/reviews/$id/appeal';

  // notifications
  static const String notifications = '/notifications';
  static const String notificationsRead = '/notifications/read';
  static String notification(String id) => '/notifications/$id';
  static const String devices = '/devices';
  static String device(String token) => '/devices/$token';
}
