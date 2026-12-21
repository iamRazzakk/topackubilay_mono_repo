import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../constants/storage_keys.dart';

/// Tokens in secure storage (Keychain / Keystore), cached in memory for sync reads;
/// user JSON and preferences in GetStorage.
class StorageService extends GetxService {
  StorageService({FlutterSecureStorage? secure, GetStorage? box})
      : _secure = secure ?? const FlutterSecureStorage(),
        _box = box ?? GetStorage();

  final FlutterSecureStorage _secure;
  final GetStorage _box;

  String? _accessToken;
  String? _refreshToken;

  Future<StorageService> init() async {
    try {
      _accessToken = await _secure.read(key: StorageKeys.accessToken);
      _refreshToken = await _secure.read(key: StorageKeys.refreshToken);
    } catch (_) {
      // Keystore can be wiped after a restore; treat as signed out.
      _accessToken = null;
      _refreshToken = null;
    }
    return this;
  }

  // ---------------------------------------------------------------- tokens
  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  bool get hasToken => (_accessToken ?? '').isNotEmpty;

  Future<void> saveTokens({required String accessToken, required String refreshToken}) async {
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    await _secure.write(key: StorageKeys.accessToken, value: accessToken);
    await _secure.write(key: StorageKeys.refreshToken, value: refreshToken);
  }

  // ---------------------------------------------------------------- user
  Map<String, dynamic>? get user {
    final value = _box.read<Object?>(StorageKeys.user);
    return value is Map ? value.cast<String, dynamic>() : null;
  }

  Future<void> saveUser(Map<String, dynamic> json) => _box.write(StorageKeys.user, json);

  /// Signs out locally: tokens and user (preferences stay).
  Future<void> clearSession() async {
    _accessToken = null;
    _refreshToken = null;
    await _secure.delete(key: StorageKeys.accessToken);
    await _secure.delete(key: StorageKeys.refreshToken);
    await _box.remove(StorageKeys.user);
  }

  // ---------------------------------------------------------------- preferences
  bool get languageSelected => _box.read<bool>(StorageKeys.languageSelected) ?? false;
  String get languageCode => _box.read<String>(StorageKeys.languageCode) ?? 'en';

  Future<void> saveLanguage(String code) async {
    await _box.write(StorageKeys.languageCode, code);
    await _box.write(StorageKeys.languageSelected, true);
  }

  String? get rememberedEmail => _box.read<String>(StorageKeys.rememberedEmail);

  /// Pass null to forget.
  Future<void> saveRememberedEmail(String? email) =>
      email == null ? _box.remove(StorageKeys.rememberedEmail) : _box.write(StorageKeys.rememberedEmail, email);

  bool get isDarkMode => _box.read<bool>(StorageKeys.themeMode) ?? false;
  Future<void> saveDarkMode(bool isDark) => _box.write(StorageKeys.themeMode, isDark);
}
