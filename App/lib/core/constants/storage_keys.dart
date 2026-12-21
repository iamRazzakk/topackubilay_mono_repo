/// Keys for secure storage (tokens) and GetStorage (user, preferences).
class StorageKeys {
  StorageKeys._();

  // flutter_secure_storage
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';

  // GetStorage
  static const String user = 'user';
  static const String languageCode = 'language_code';
  static const String languageSelected = 'language_selected';
  static const String rememberedEmail = 'remembered_email';
  static const String themeMode = 'theme_mode_dark';
  static const String biometricEnabled = 'biometric_enabled';
}
