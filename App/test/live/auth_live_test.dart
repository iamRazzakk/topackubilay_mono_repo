// Live contract test against a running backend (`cd ../backend && docker compose up -d`).
// Skipped unless LIVE_API is set:
//
//   $env:LIVE_API='http://localhost:5000/api/v1'; flutter test test/live
@Tags(['live'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/constants/api_endpoints.dart';
import 'package:topackubilay/core/network/api_client.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';

import '../helpers/mocks.dart';

void main() {
  final baseUrl = Platform.environment['LIVE_API'];

  test('register → login → profile → silent refresh → change password → logout', () async {
    final storage = inMemoryStorage();
    final api = ApiClient(storage, baseUrl: baseUrl)..onInit();
    final auth = AuthRepository(api);
    final profile = ProfileRepository(api);
    final email = 'live.${DateTime.now().millisecondsSinceEpoch}@example.com';

    final registered = await auth.register(role: UserRole.customer, name: 'Live Customer', email: email, password: 'Customer123!', language: 'fr');
    expect(registered.user.language, 'fr');

    final session = await auth.login(email: email, password: 'Customer123!');
    await storage.saveTokens(accessToken: session.token, refreshToken: session.refreshToken);
    expect((await profile.fetch()).email, email);

    // Expired/invalid access token → interceptor refreshes and retries.
    var refreshed = 0;
    api.onSessionRefreshed = (_) => refreshed++;
    await storage.saveTokens(accessToken: 'invalid-token', refreshToken: session.refreshToken);
    expect((await profile.fetch()).email, email);
    expect(refreshed, 1);
    expect(storage.refreshToken, isNot(session.refreshToken), reason: 'refresh tokens rotate');

    final changed = await auth.changePassword(currentPassword: 'Customer123!', newPassword: 'Customer456!');
    await storage.saveTokens(accessToken: changed.token, refreshToken: changed.refreshToken);
    expect((await profile.fetch()).email, email, reason: 'this device stays signed in');

    await expectLater(
      auth.login(email: email, password: 'Customer123!'),
      throwsA(isA<ApiException>().having((error) => error.isUnauthorized, '401', isTrue)),
    );

    await auth.logout();
    await expectLater(
      api.post(ApiEndpoints.refresh, body: {'refreshToken': changed.refreshToken}, skipAuth: true, map: Mappers.none),
      throwsA(isA<ApiException>()),
    );
  }, skip: baseUrl == null ? 'set LIVE_API to run against a backend' : false);

  test('validation errors map to form fields', () async {
    final api = ApiClient(inMemoryStorage(), baseUrl: baseUrl)..onInit();
    await expectLater(
      AuthRepository(api).register(role: UserRole.customer, name: 'X', email: 'not-an-email', password: 'short'),
      throwsA(isA<ApiException>()
          .having((error) => error.fieldError('email'), 'email', isNotNull)
          .having((error) => error.fieldError('password'), 'password', contains('8'))),
    );
  }, skip: baseUrl == null ? 'set LIVE_API to run against a backend' : false);
}
