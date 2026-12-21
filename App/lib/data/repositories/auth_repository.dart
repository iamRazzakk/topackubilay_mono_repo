import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/user_model.dart';

class AuthRepository {
  AuthRepository(this._api);

  final ApiClient _api;

  Future<AuthSession> register({
    required UserRole role,
    required String name,
    required String email,
    required String password,
    String? phone,
    String? language,
    String? vatNumber,
  }) =>
      _api.post(
        ApiEndpoints.register,
        skipAuth: true,
        body: {
          'role': role.apiValue,
          'name': name,
          'email': email,
          'password': password,
          'phone': ?phone,
          'language': ?language,
          'vatNumber': ?vatNumber,
        },
        map: Mappers.object(AuthSession.fromJson),
      );

  Future<AuthSession> login({required String email, required String password}) => _api.post(
        ApiEndpoints.login,
        skipAuth: true,
        body: {'email': email, 'password': password},
        map: Mappers.object(AuthSession.fromJson),
      );

  Future<void> forgotPassword(String email) =>
      _api.post(ApiEndpoints.forgotPassword, skipAuth: true, body: {'email': email}, map: Mappers.none);

  Future<void> resetPassword({required String email, required String code, required String newPassword}) => _api.post(
        ApiEndpoints.resetPassword,
        skipAuth: true,
        body: {'email': email, 'code': code, 'newPassword': newPassword},
        map: Mappers.none,
      );

  Future<AuthSession> changePassword({required String currentPassword, required String newPassword}) => _api.post(
        ApiEndpoints.changePassword,
        body: {'currentPassword': currentPassword, 'newPassword': newPassword},
        map: Mappers.object(AuthSession.fromJson),
      );

  /// Revokes the refresh token on the server (best effort).
  Future<void> logout() async {
    final refreshToken = _api.storage.refreshToken;
    await _api.post(ApiEndpoints.logout, body: {'refreshToken': ?refreshToken}, map: Mappers.none);
  }
}
