import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/constants/app_strings.dart';
import 'package:topackubilay/core/network/api_client.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/user_model.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockStorageService storage;
  late MockSocketService socket;
  late ApiClient api;

  final customerSession = AuthSession.fromJson(loadFixtureMap('auth_session_customer'));
  final employeeSession = AuthSession.fromJson(loadFixtureMap('auth_session_employee'));
  final pendingSession = AuthSession.fromJson(loadFixtureMap('auth_session_technician_pending'));

  setUpAll(registerFallbacks);

  SessionService build({String? accessToken, Map<String, dynamic>? user}) {
    storage = inMemoryStorage(accessToken: accessToken, refreshToken: accessToken == null ? null : 'refresh', user: user);
    socket = MockSocketService();
    when(() => socket.connect(any())).thenReturn(null);
    when(() => socket.disconnect()).thenReturn(null);
    api = ApiClient(storage, baseUrl: 'http://localhost');
    return Get.put(SessionService(storage, api, socket));
  }

  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  group('start', () {
    test('saves tokens and user, sets the current user and connects the socket', () async {
      final session = build();
      expect(session.isLoggedIn, isFalse);

      await session.start(customerSession);

      expect(storage.accessToken, 'test-access-token');
      expect(storage.refreshToken, 'test-refresh-token');
      expect(storage.user?['email'], customerSession.user.email);
      expect(session.currentUser.value?.id, customerSession.user.id);
      expect(session.isLoggedIn, isTrue);
      verify(() => socket.connect('test-access-token')).called(1);
    });
  });

  group('resume', () {
    test('restores the cached user and connects with the stored token', () {
      final session = build(accessToken: 'cached-token', user: customerSession.user.toJson());

      session.resume();

      expect(session.currentUser.value?.email, customerSession.user.email);
      expect(session.isLoggedIn, isTrue);
      verify(() => socket.connect('cached-token')).called(1);
    });

    test('does nothing without a token', () {
      final session = build(user: customerSession.user.toJson());

      session.resume();

      expect(session.currentUser.value, isNull);
      verifyNever(() => socket.connect(any()));
    });

    test('does nothing without a cached user', () {
      final session = build(accessToken: 'cached-token');

      session.resume();

      expect(session.currentUser.value, isNull);
      expect(session.isLoggedIn, isFalse);
      verifyNever(() => socket.connect(any()));
    });
  });

  test('clear disconnects the socket and wipes the session', () async {
    final session = build();
    await session.start(customerSession);

    await session.clear();

    verify(() => socket.disconnect()).called(1);
    verify(() => storage.clearSession()).called(1);
    expect(session.currentUser.value, isNull);
    expect(storage.accessToken, isNull);
    expect(session.isLoggedIn, isFalse);
  });

  test('updateUser replaces the current user and caches it', () async {
    final session = build();
    await session.start(customerSession);
    final fresh = UserModel.fromJson(loadFixtureMap('profile_user'));

    await session.updateUser(fresh);

    expect(session.currentUser.value?.id, fresh.id);
    expect(storage.user?['id'], fresh.id);
  });

  group('role getters', () {
    test('customer', () async {
      final session = build();
      await session.start(customerSession);
      expect(session.role, UserRole.customer);
      expect(session.isCustomer, isTrue);
      expect(session.isTechnician, isFalse);
      expect(session.isEmployee, isFalse);
      expect(session.isPendingTechnician, isFalse);
    });

    test('employee', () async {
      final session = build();
      await session.start(employeeSession);
      expect(session.role, UserRole.employee);
      expect(session.isEmployee, isTrue);
      expect(session.isCustomer, isFalse);
    });

    test('pending technician', () async {
      final session = build();
      await session.start(pendingSession);
      expect(session.role, UserRole.technician);
      expect(session.isTechnician, isTrue);
      expect(session.isPendingTechnician, isTrue);
    });

    test('signed out', () {
      final session = build();
      expect(session.role, isNull);
      expect(session.isCustomer, isFalse);
      expect(session.isTechnician, isFalse);
      expect(session.isEmployee, isFalse);
      expect(session.isPendingTechnician, isFalse);
    });
  });

  group('ApiClient wiring', () {
    test('onSessionRefreshed updates the user, caches it and reconnects', () async {
      final session = build();
      await session.start(customerSession);
      clearInteractions(socket);
      final refreshed = AuthSession(token: 'new-token', refreshToken: 'new-refresh', user: employeeSession.user);

      expect(api.onSessionRefreshed, isNotNull);
      api.onSessionRefreshed!(refreshed);

      expect(session.currentUser.value?.id, employeeSession.user.id);
      expect(storage.user?['id'], employeeSession.user.id);
      verify(() => socket.connect('new-token')).called(1);
    });

    testWidgets('onSessionExpired signs out and goes to login with a message', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final session = build();
      await session.start(customerSession);

      api.onSessionExpired!();
      await pumpTransitions(tester);

      expect(session.currentUser.value, isNull);
      expect(storage.accessToken, isNull);
      verify(() => socket.disconnect()).called(1);
      expect(Get.currentRoute, Routes.LOGIN);
      expect(find.text(AppStrings.sessionExpired), findsOneWidget);
      await settleSnackbars(tester);
    });
  });

  group('expire', () {
    testWidgets('navigates to login once', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final session = build();
      await session.start(customerSession);

      await session.expire();
      await pumpTransitions(tester);
      expect(Get.currentRoute, Routes.LOGIN);

      // Already signed out: a second expiry is ignored.
      await session.expire();
      await pumpTransitions(tester);
      verify(() => socket.disconnect()).called(1);
      expect(Get.currentRoute, Routes.LOGIN);
      await settleSnackbars(tester);
    });

    testWidgets('on the login screen it signs out without navigating or a message', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.LOGIN);
      final session = build();
      await session.start(customerSession);

      await session.expire();
      await pumpTransitions(tester);

      expect(session.currentUser.value, isNull);
      expect(Get.currentRoute, Routes.LOGIN);
      expect(find.text(AppStrings.sessionExpired), findsNothing);
    });

    testWidgets('signed out already → no-op', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      build();

      await Get.find<SessionService>().expire();
      await pumpTransitions(tester);

      verifyNever(() => socket.disconnect());
      expect(Get.currentRoute, Routes.MAIN);
    });
  });
}
