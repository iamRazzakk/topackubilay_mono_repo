import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_client.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/features/splash/controllers/splash_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockStorageService storage;
  late MockSocketService socket;
  late MockProfileRepository profile;
  late SessionService session;

  final customer = userFromSession('auth_session_customer');
  final employee = userFromSession('auth_session_employee');
  final pendingTechnician = userFromSession('auth_session_technician_pending');

  setUpAll(registerFallbacks);
  tearDown(Get.reset);

  /// Starts the splash with [user] cached (and a token when [user] is set).
  Future<void> launch(WidgetTester tester, {UserModel? user, bool languageSelected = true}) async {
    await pumpRouterHarness(tester);
    storage = inMemoryStorage(
      accessToken: user == null ? null : 'cached-token',
      refreshToken: user == null ? null : 'cached-refresh',
      user: user?.toJson(),
      languageSelected: languageSelected,
    );
    socket = MockSocketService();
    when(() => socket.connect(any())).thenReturn(null);
    when(() => socket.disconnect()).thenReturn(null);
    profile = MockProfileRepository();
    session = Get.put(SessionService(storage, ApiClient(storage, baseUrl: 'http://localhost'), socket));
    Get.put(SplashController(storage, session, profile));
    // onReady runs after the next frame; make sure there is one.
    tester.binding.scheduleFrame();
  }

  /// Past the 1.2 s minimum splash, plus route transitions.
  Future<void> finishSplash(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await pumpTransitions(tester);
    await pumpTransitions(tester);
  }

  testWidgets('first launch → language', (tester) async {
    await launch(tester, user: customer, languageSelected: false);
    await finishSplash(tester);

    expect(Get.currentRoute, Routes.LANGUAGE);
    verifyNever(() => profile.fetch());
  });

  testWidgets('no token → login', (tester) async {
    await launch(tester);
    await finishSplash(tester);

    expect(Get.currentRoute, Routes.LOGIN);
    verifyNever(() => profile.fetch());
  });

  testWidgets('waits for the minimum splash before navigating', (tester) async {
    await launch(tester);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(Get.currentRoute, Routes.SPLASH);

    await finishSplash(tester);
    expect(Get.currentRoute, Routes.LOGIN);
  });

  testWidgets('signed in → refreshes the profile → main', (tester) async {
    await launch(tester, user: customer);
    final fresh = UserModel.fromJson(loadFixtureMap('profile_user'));
    when(() => profile.fetch()).thenAnswer((_) async => fresh);

    await finishSplash(tester);

    verify(() => profile.fetch()).called(1);
    expect(session.currentUser.value?.id, fresh.id);
    expect(storage.user?['id'], fresh.id);
    verify(() => socket.connect('cached-token')).called(1);
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('pending technician → pending approval', (tester) async {
    await launch(tester, user: pendingTechnician);
    when(() => profile.fetch()).thenAnswer((_) async => pendingTechnician);

    await finishSplash(tester);

    expect(Get.currentRoute, Routes.PENDING_APPROVAL);
  });

  testWidgets('employee who must change password → main, then password screen (forced)', (tester) async {
    await launch(tester, user: employee);
    when(() => profile.fetch()).thenAnswer((_) async => employee);

    await finishSplash(tester);

    expect(Get.currentRoute, Routes.PASSWORD_MANAGE);
    expect(Get.arguments, {'forced': true});
    Get.back();
    await pumpTransitions(tester);
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('offline → keeps the cached user and goes to main', (tester) async {
    await launch(tester, user: customer);
    when(() => profile.fetch()).thenThrow(const ApiException('No internet', isNetwork: true));

    await finishSplash(tester);

    expect(session.currentUser.value?.id, customer.id);
    expect(storage.accessToken, 'cached-token');
    verifyNever(() => socket.disconnect());
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('401 → clears the session → login', (tester) async {
    await launch(tester, user: customer);
    when(() => profile.fetch()).thenThrow(const ApiException('Unauthorized', statusCode: 401));

    await finishSplash(tester);

    expect(session.currentUser.value, isNull);
    expect(storage.accessToken, isNull);
    verify(() => socket.disconnect()).called(1);
    expect(Get.currentRoute, Routes.LOGIN);
  });
}
