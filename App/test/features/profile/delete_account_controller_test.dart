import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';
import 'package:topackubilay/features/profile/controllers/delete_account_controller.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

void main() {
  late MockProfileRepository profile;
  late MockSessionService session;

  setUp(() {
    Get.testMode = true;
    profile = MockProfileRepository();
    session = withLifecycle(fakeSession(user: userFromSession('auth_session_customer')));
    Get.put<ProfileRepository>(profile);
    Get.put<SessionService>(session);
  });

  tearDown(Get.reset);

  test('confirm word must match exactly (trimmed)', () {
    final c = DeleteAccountController();
    expect(c.isConfirmed.value, isFalse);
    c.onConfirmChanged('delete');
    expect(c.isConfirmed.value, isFalse);
    c.onConfirmChanged('  DELETE ');
    expect(c.isConfirmed.value, isTrue);
    c.onConfirmChanged('DELET');
    expect(c.isConfirmed.value, isFalse);
  });

  testWidgets('not confirmed → nothing happens', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.DELETE_ACCOUNT);
    final c = DeleteAccountController();
    await c.deleteAccount();
    await tester.pump();
    expect(find.byType(AlertDialog), findsNothing);
    verifyNever(() => profile.deleteAccount());
  });

  testWidgets('dialog cancelled → account kept', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.DELETE_ACCOUNT);
    final c = DeleteAccountController()..onConfirmChanged('DELETE');
    final future = c.deleteAccount();
    await tester.pump();
    expect(find.text('Delete account?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await pumpTransitions(tester);
    await future;
    verifyNever(() => profile.deleteAccount());
    expect(Get.currentRoute, Routes.DELETE_ACCOUNT);
  });

  testWidgets('confirmed → deletes, clears session, goes to LOGIN', (tester) async {
    when(() => profile.deleteAccount()).thenAnswer((_) async {});
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.toNamed(Routes.DELETE_ACCOUNT);
    await pumpTransitions(tester);
    final c = DeleteAccountController()..onConfirmChanged('DELETE');
    final future = c.deleteAccount();
    await tester.pump();
    await tester.tap(find.text('Delete'));
    await pumpTransitions(tester);
    await future;
    await pumpTransitions(tester);

    verify(() => profile.deleteAccount()).called(1);
    verify(() => session.clear()).called(1);
    expect(session.currentUser.value, isNull);
    expect(Get.currentRoute, Routes.LOGIN);
    expect(find.text('Your account has been deleted'), findsOneWidget);
    expect(c.isDeleting.value, isFalse);
    await settleSnackbars(tester);
  });

  testWidgets('server error → message shown, session kept', (tester) async {
    when(() => profile.deleteAccount()).thenThrow(const ApiException('Settle open jobs first', statusCode: 409));
    await pumpRouterHarness(tester, initialRoute: Routes.DELETE_ACCOUNT);
    final c = DeleteAccountController()..onConfirmChanged('DELETE');
    final future = c.deleteAccount();
    await tester.pump();
    await tester.tap(find.text('Delete'));
    await pumpTransitions(tester);
    await future;
    await pumpTransitions(tester);

    verifyNever(() => session.clear());
    expect(Get.currentRoute, Routes.DELETE_ACCOUNT);
    expect(find.text('Settle open jobs first'), findsOneWidget);
    expect(c.isDeleting.value, isFalse);
    await settleSnackbars(tester);
  });
}
