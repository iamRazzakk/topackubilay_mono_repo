import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late AuthRepository repo;

  setUp(() {
    h = RepoHarness(refreshToken: 'r1');
    repo = AuthRepository(h.api);
  });

  void expectSession(AuthSession session, Map fixture) {
    expect(session.token, fixture['token']);
    expect(session.refreshToken, fixture['refreshToken']);
    expect(session.user.id, fixture['user']['id']);
    expect(session.user.email, fixture['user']['email']);
    expect(session.user.name, fixture['user']['name']);
  }

  test('register posts all fields without auth and parses the session', () async {
    final fixture = h.reply('auth_session_technician_pending') as Map;

    final session = await repo.register(
      role: UserRole.technician,
      name: 'Tom',
      email: 'tom@example.com',
      password: 'secret123',
      phone: '+32123',
      language: 'fr',
      vatNumber: 'BE0123',
    );

    expectRequest(h.last, method: 'POST', path: '/auth/register', skipAuth: true, body: {
      'role': UserRole.technician.apiValue,
      'name': 'Tom',
      'email': 'tom@example.com',
      'password': 'secret123',
      'phone': '+32123',
      'language': 'fr',
      'vatNumber': 'BE0123',
    });
    expect(UserRole.technician.apiValue, 'technician');
    expectSession(session, fixture);
  });

  test('register omits null optional fields', () async {
    h.reply('auth_session_customer');

    await repo.register(role: UserRole.customer, name: 'Claire', email: 'c@example.com', password: 'secret123');

    expectRequest(h.last, method: 'POST', path: '/auth/register', skipAuth: true, body: {
      'role': 'customer',
      'name': 'Claire',
      'email': 'c@example.com',
      'password': 'secret123',
    });
  });

  test('login posts credentials without auth and parses the session', () async {
    final fixture = h.reply('auth_session_customer') as Map;

    final session = await repo.login(email: 'c@example.com', password: 'secret123');

    expectRequest(h.last, method: 'POST', path: '/auth/login', skipAuth: true, body: {'email': 'c@example.com', 'password': 'secret123'});
    expectSession(session, fixture);
  });

  test('forgotPassword posts the email without auth', () async {
    h.data = null;

    await repo.forgotPassword('c@example.com');

    expectRequest(h.last, method: 'POST', path: '/auth/forgot-password', skipAuth: true, body: {'email': 'c@example.com'});
  });

  test('resetPassword posts email, code and new password without auth', () async {
    h.data = null;

    await repo.resetPassword(email: 'c@example.com', code: '123456', newPassword: 'newSecret1');

    expectRequest(h.last,
        method: 'POST',
        path: '/auth/reset-password',
        skipAuth: true,
        body: {'email': 'c@example.com', 'code': '123456', 'newPassword': 'newSecret1'});
  });

  test('changePassword posts with auth and parses the new session', () async {
    final fixture = h.reply('auth_session_employee') as Map;

    final session = await repo.changePassword(currentPassword: 'old', newPassword: 'newSecret1');

    expectRequest(h.last,
        method: 'POST', path: '/auth/change-password', body: {'currentPassword': 'old', 'newPassword': 'newSecret1'});
    expectSession(session, fixture);
  });

  test('logout sends the stored refresh token', () async {
    h.data = null;

    await repo.logout();

    expectRequest(h.last, method: 'POST', path: '/auth/logout', body: {'refreshToken': 'r1'});
  });

  test('logout without a refresh token sends an empty body', () async {
    final noRefresh = RepoHarness();

    await AuthRepository(noRefresh.api).logout();

    expectRequest(noRefresh.last, method: 'POST', path: '/auth/logout', body: <String, dynamic>{});
  });
}
