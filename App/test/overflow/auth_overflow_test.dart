import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/data/models/technician_profile_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/features/auth/controllers/forgot_password_controller.dart';
import 'package:topackubilay/features/auth/controllers/login_controller.dart';
import 'package:topackubilay/features/auth/controllers/pending_approval_controller.dart';
import 'package:topackubilay/features/auth/controllers/register_controller.dart';
import 'package:topackubilay/features/auth/views/choose_role_view.dart';
import 'package:topackubilay/features/auth/views/forgot_password_view.dart';
import 'package:topackubilay/features/auth/views/login_view.dart';
import 'package:topackubilay/features/auth/views/otp_view.dart';
import 'package:topackubilay/features/auth/views/pending_approval_view.dart';
import 'package:topackubilay/features/auth/views/register_view.dart';
import 'package:topackubilay/features/auth/views/widgets/auth_scaffold.dart';

import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

/// Auth screens with every long locale on small phones (no keyboard open).
void main() {
  setUpAll(registerFallbacks);
  tearDown(Get.reset);

  /// Pumps [view], asserts, scrolls to the bottom (if scrollable), asserts.
  Future<void> check(
    WidgetTester tester,
    Widget view,
    Size size,
    String locale,
  ) async {
    await pumpForOverflow(tester, view, size: size, locale: locale);
    expectNoOverflow(tester);
    final scrollables = find.byType(Scrollable);
    if (scrollables.evaluate().isNotEmpty) {
      await tester.drag(scrollables.first, const Offset(0, -3000));
      await tester.pump();
      expectNoOverflow(tester);
    }
  }

  RegisterController register() => RegisterController(
    MockAuthRepository(),
    fakeSession(),
    inMemoryStorage(),
    MockUploadRepository(),
    MockTechnicianRepository(),
  );

  overflowMatrix('AuthSwitchLine with long texts', (
    tester,
    size,
    locale,
  ) async {
    await pumpForOverflow(
      tester,
      Builder(
        builder: (_) => Column(
          children: [
            AuthSwitchLine(question: longText, action: longWord, onTap: () {}),
            AuthSwitchLine(question: longWord, action: longText, onTap: () {}),
          ],
        ),
      ),
      size: size,
      locale: locale,
      wrapInScaffold: true,
    );
    expectNoOverflow(tester);
  });

  overflowMatrix('LoginView', (tester, size, locale) async {
    Get.put(
      LoginController(MockAuthRepository(), fakeSession(), inMemoryStorage()),
    );
    await check(tester, const LoginView(), size, locale);
    expect(find.byType(Checkbox), findsOneWidget);
  }, withKeyboard: true);

  overflowMatrix('ChooseRoleView', (tester, size, locale) async {
    Get.put(register());
    await check(tester, const ChooseRoleView(), size, locale);
  });

  overflowMatrix('RegisterView (customer)', (tester, size, locale) async {
    Get.put(register());
    await check(tester, const RegisterView(), size, locale);
  }, withKeyboard: true);

  overflowMatrix('RegisterView (technician, long CBE file, missing error)', (
    tester,
    size,
    locale,
  ) async {
    final controller = Get.put(register())
      ..role.value = UserRole.technician
      ..cbeFileName.value = '$longWord.pdf'
      ..cbeMissing.value = true;
    expect(controller.isTechnician, isTrue);
    await check(tester, const RegisterView(), size, locale);
  }, withKeyboard: true);

  overflowMatrix('ForgotPasswordView', (tester, size, locale) async {
    Get.put(ForgotPasswordController(MockAuthRepository()));
    await check(tester, const ForgotPasswordView(), size, locale);
  }, withKeyboard: true);

  overflowMatrix('OtpView (long email, resend countdown)', (
    tester,
    size,
    locale,
  ) async {
    Get.put(ForgotPasswordController(MockAuthRepository()))
      ..emailController.text = '$longWord@$longWord.example.com'
      ..resendIn.value = 59;
    await check(tester, const OtpView(), size, locale);
  }, withKeyboard: true);

  for (final rejectedCase in [false, true]) {
    overflowMatrix(
      'PendingApprovalView (${rejectedCase ? 'rejected, long reason' : 'pending, long name'})',
      (tester, size, locale) async {
        final pending = userFromSession('auth_session_technician_pending');
        final user = UserModel.fromJson({
          ...pending.toJson(),
          'firstName': longWord,
          'name': longName,
          'status': rejectedCase ? 'rejected' : 'pending',
        });
        final technicians = MockTechnicianRepository();
        when(() => technicians.me()).thenAnswer(
          (_) async => TechnicianMe(
            user: user,
            profile: TechnicianProfile(rejectionReason: longText),
          ),
        );
        Get.put(
          PendingApprovalController(
            fakeSession(user: user),
            MockProfileRepository(),
            technicians,
          ),
        );
        await check(tester, const PendingApprovalView(), size, locale);
      },
    );
  }
}
