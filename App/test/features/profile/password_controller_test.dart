import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/storage_service.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';
import 'package:topackubilay/features/profile/controllers/password_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

void main() {
  late MockAuthRepository auth;
  late MockStorageService storage;
  late MockSessionService session;
  final newSession = AuthSession.fromJson(loadFixtureMap('auth_session_customer'));

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    auth = MockAuthRepository();
    storage = withLifecycle(inMemoryStorage(accessToken: 'old-access', refreshToken: 'old-refresh'));
    session = withLifecycle(fakeSession(user: newSession.user));
    Get.put<AuthRepository>(auth);
    Get.put<StorageService>(storage);
    Get.put<SessionService>(session);
  });

  tearDown(Get.reset);

  List<Widget> fields(PasswordController c) => [
        TextFormField(controller: c.currentController, validator: c.validateCurrentPassword),
        TextFormField(controller: c.newController, validator: c.validatePassword),
        TextFormField(controller: c.confirmController, validator: c.validateConfirmPassword),
      ];

  void fill(PasswordController c, {String current = 'OldPass123', String next = 'NewPass123', String? confirm}) {
    c.currentController.text = current;
    c.newController.text = next;
    c.confirmController.text = confirm ?? next;
  }

  testWidgets('forced flag read from route arguments', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.toNamed(Routes.PASSWORD_MANAGE, arguments: {'forced': true});
    await pumpTransitions(tester);
    expect(Get.put(PasswordController()).forced, isTrue);
  });

  testWidgets('no arguments → not forced', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.toNamed(Routes.PASSWORD_MANAGE);
    await pumpTransitions(tester);
    expect(Get.put(PasswordController()).forced, isFalse);
  });

  test('validators', () {
    final c = PasswordController();
    expect(c.validateCurrentPassword(''), 'Current password is required');
    c.currentController.text = 'OldPass123';
    expect(c.validatePassword('short'), 'Use at least 8 characters');
    expect(c.validatePassword('OldPass123'), 'Choose a password different from the current one');
    expect(c.validatePassword('NewPass123'), isNull);
    c.newController.text = 'NewPass123';
    expect(c.validateConfirmPassword('Other1234'), 'Passwords do not match');
    expect(c.validateConfirmPassword('NewPass123'), isNull);
  });

  testWidgets('invalid form → no request', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = Get.put(PasswordController());
    await pushFormHost(tester, c.formKey, fields: fields(c));
    fill(c, confirm: 'Mismatch123');
    await c.submit();
    await tester.pump();
    expect(find.text('Passwords do not match'), findsOneWidget);
    verifyNever(() => auth.changePassword(currentPassword: any(named: 'currentPassword'), newPassword: any(named: 'newPassword')));
  });

  testWidgets('success → new tokens saved, user updated, back + snackbar', (tester) async {
    when(() => auth.changePassword(currentPassword: any(named: 'currentPassword'), newPassword: any(named: 'newPassword')))
        .thenAnswer((_) async => newSession);
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = Get.put(PasswordController());
    await pushFormHost(tester, c.formKey, fields: fields(c), routeName: Routes.PASSWORD_MANAGE);
    fill(c);
    await c.submit();
    await pumpTransitions(tester);

    verify(() => auth.changePassword(currentPassword: 'OldPass123', newPassword: 'NewPass123')).called(1);
    verify(() => storage.saveTokens(accessToken: newSession.token, refreshToken: newSession.refreshToken)).called(1);
    expect(storage.accessToken, newSession.token);
    expect(storage.refreshToken, newSession.refreshToken);
    verify(() => session.updateUser(newSession.user)).called(1);
    expect(Get.currentRoute, Routes.MAIN);
    expect(find.text('Your password has been changed'), findsOneWidget);
    expect(c.isSaving.value, isFalse);
    await settleSnackbars(tester);
  });

  testWidgets('wrong current password → field error + message, tokens kept', (tester) async {
    when(() => auth.changePassword(currentPassword: any(named: 'currentPassword'), newPassword: any(named: 'newPassword')))
        .thenThrow(const ApiException('Current password is incorrect',
            statusCode: 400, fieldErrors: {'currentPassword': 'Current password is incorrect'}));
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = Get.put(PasswordController());
    await pushFormHost(tester, c.formKey, fields: fields(c), routeName: Routes.PASSWORD_MANAGE);
    fill(c);
    await c.submit();
    await pumpTransitions(tester);

    expect(c.fieldErrors['currentPassword'], 'Current password is incorrect');
    expect(find.text('Current password is incorrect'), findsOneWidget);
    expect(storage.accessToken, 'old-access');
    verifyNever(() => session.updateUser(any()));
    expect(Get.currentRoute, Routes.PASSWORD_MANAGE);
    expect(c.isSaving.value, isFalse);
    await settleSnackbars(tester);
  });
}
