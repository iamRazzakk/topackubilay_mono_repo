import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// Build-time configuration (`--dart-define`). No secrets live in the repo.
///
///   flutter run --dart-define=API_BASE_URL=http://46.202.190.171:5000/api/v1 \
///               --dart-define=STRIPE_PUBLISHABLE_KEY=pk_test_...
class AppConfig {
  AppConfig._();

  static const String _apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// Publishable key fallback; the backend also sends one with every PaymentSheet.
  static const String stripePublishableKey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');

  static const String merchantDisplayName = 'Belwork';

  /// `--dart-define=API_BASE_URL=...`, else the local backend
  /// (10.0.2.2 is the host machine from the Android emulator).
  static String get apiBaseUrl {
    if (_apiBaseUrl.isNotEmpty) return _apiBaseUrl.replaceAll(RegExp(r'/+$'), '');
    if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:5000/api/v1';
    return 'http://localhost:5000/api/v1';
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
