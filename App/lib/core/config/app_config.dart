/// Build-time configuration (`--dart-define`). No secrets live in the repo.
///
/// `flutter run` talks to the production API. For a local backend:
///   `flutter run --dart-define=API_BASE_URL=http://YOUR_MAC_IP:5000/api/v1`
class AppConfig {
  AppConfig._();

  static const String _apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// Publishable key fallback; the backend also sends one with every PaymentSheet.
  static const String stripePublishableKey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');

  static const String merchantDisplayName = 'Belwork';

  /// The production API (VPS). Switch to an https domain once it has a domain + SSL.
  static const String productionApiUrl = 'http://46.202.190.171:5000/api/v1';

  /// `--dart-define=API_BASE_URL=...`, else the production API.
  static String get apiBaseUrl {
    if (_apiBaseUrl.isNotEmpty) return _apiBaseUrl.replaceAll(RegExp(r'/+$'), '');
    return productionApiUrl;
  }

  /// Socket.IO lives on the API origin.
  static String get socketOrigin {
    final uri = Uri.parse(apiBaseUrl);
    return uri.replace(path: '', query: null).toString().replaceAll(RegExp(r'/+$'), '');
  }

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration uploadTimeout = Duration(minutes: 2);

  static const int pageSize = 10;
}
