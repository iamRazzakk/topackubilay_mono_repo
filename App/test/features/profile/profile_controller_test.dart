import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';
import 'package:topackubilay/features/profile/controllers/profile_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

void main() {
  late MockProfileRepository profile;
  late MockSessionService session;
  late MockAuthRepository auth;
  final user = userFromSession('auth_session_customer');

  setUp(() {
    Get.testMode = true;
    profile = MockProfileRepository();
    auth = MockAuthRepository();
    session = withLifecycle(fakeSession(user: user));
    Get.put<ProfileRepository>(profile);
    Get.put<AuthRepository>(auth);
    Get.put<SessionService>(session);
  });

  tearDown(Get.reset);

  test('contactSupport opens a mail to support@belwork.be', () async {
    final links = withLifecycle(MockLinkService());
    when(() => links.email(any(), subject: any(named: 'subject'))).thenAnswer((_) async => true);
    Get.put<LinkService>(links);
    await ProfileController().contactSupport();
    verify(() => links.email('support@belwork.be', subject: 'Belwork support')).called(1);
  });

  test('user comes from the session', () {
    final c = ProfileController();
    expect(c.user?.id, user.id);
  });

  test('refreshProfile stores the fetched user in the session', () async {
    final fetched = UserModel.fromJson(loadFixtureMap('profile_user'));
    when(() => profile.fetch()).thenAnswer((_) async => fetched);
    final c = ProfileController();
    await c.refreshProfile();
    verify(() => session.updateUser(fetched)).called(1);
    expect(c.user?.name, fetched.name);
  });

  testWidgets('refreshProfile error → message, user kept', (tester) async {
    when(() => profile.fetch()).thenThrow(const ApiException('Server down', statusCode: 500));
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = ProfileController();
    await c.refreshProfile();
    await pumpTransitions(tester);
    expect(find.text('Server down'), findsOneWidget);
    expect(c.user?.id, user.id);
    verifyNever(() => session.updateUser(any()));
    await settleSnackbars(tester);
  });

  testWidgets('logout cancelled → stays signed in', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = ProfileController();
    final future = c.logout();
    await tester.pump();
    await tapDialogButton(tester, 'Cancel');
    await future;
    verifyNever(() => session.clear());
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('logout confirmed → session cleared, LOGIN', (tester) async {
    when(() => auth.logout()).thenAnswer((_) async {});
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = ProfileController();
    final future = c.logout();
    await tester.pump();
    await tapDialogButton(tester, 'Log out');
    await future;
    await pumpTransitions(tester);
    verify(() => session.clear()).called(1);
    expect(Get.currentRoute, Routes.LOGIN);
    expect(c.isLoggingOut.value, isFalse);
  });
}
