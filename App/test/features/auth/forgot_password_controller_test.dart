import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/features/auth/controllers/forgot_password_controller.dart';
import 'package:topackubilay/features/auth/views/forgot_password_view.dart';
import 'package:topackubilay/features/auth/views/otp_view.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockAuthRepository auth;
  late ForgotPasswordController controller;

  tearDown(Get.reset);

  Finder field(int index) => find.byType(TextFormField).at(index);

  Future<void> tapText(WidgetTester tester, String text) async {
    // The last match is the button (titles can repeat its label).
    await tester.ensureVisible(find.text(text).last);
    await tester.tap(find.text(text).last);
    await pumpTransitions(tester);
  }

  /// Opens [page] (the email or the code screen) with a fresh controller.
  Future<void> open(WidgetTester tester, Widget Function() page, {String email = ''}) async {
    phoneScreen(tester);
    await pumpRouterHarness(tester, initialRoute: Routes.LOGIN);
    auth = MockAuthRepository();
    controller = Get.put(ForgotPasswordController(auth));
    controller.emailController.text = email;
    Get.to(page);
    await pumpTransitions(tester);
  }

  group('send code', () {
    testWidgets('invalid email → validation error, no request', (tester) async {
      await open(tester, () => const ForgotPasswordView());
      await tester.enterText(field(0), 'nope');

      await tapText(tester, 'Send code');

      expect(find.text('Enter a valid email address'), findsOneWidget);
      verifyNever(() => auth.forgotPassword(any()));
    });

    testWidgets('sends the code, opens the code screen and starts the 60 s countdown', (tester) async {
      await open(tester, () => const ForgotPasswordView());
      when(() => auth.forgotPassword(any())).thenAnswer((_) async {});
      await tester.enterText(field(0), ' claire@example.com ');

      await tapText(tester, 'Send code');

      verify(() => auth.forgotPassword('claire@example.com')).called(1);
      expect(Get.currentRoute, Routes.OTP);
      expect(controller.resendIn.value, inInclusiveRange(59, 60));
      expect(controller.isSending.value, isFalse);

      await tester.pump(const Duration(seconds: 10));
      expect(controller.resendIn.value, inInclusiveRange(49, 50));

      await tester.pump(const Duration(seconds: 61));
      expect(controller.resendIn.value, 0);
    });

    testWidgets('server error → snackbar, stays on the screen', (tester) async {
      await open(tester, () => const ForgotPasswordView());
      when(() => auth.forgotPassword(any())).thenThrow(const ApiException('Too many requests', statusCode: 429));
      await tester.enterText(field(0), 'claire@example.com');

      await tapText(tester, 'Send code');

      expect(find.text('Too many requests'), findsOneWidget);
      expect(Get.currentRoute, isNot(Routes.OTP));
      expect(controller.resendIn.value, 0);
      expect(controller.isSending.value, isFalse);
      await settleSnackbars(tester);
    });
  });

  group('code screen', () {
    testWidgets('can retry the reset after a network error', (tester) async {
      await open(tester, () => const OtpView(), email: 'claire@example.com');
      when(() => auth.resetPassword(email: any(named: 'email'), code: any(named: 'code'), newPassword: any(named: 'newPassword')))
          .thenThrow(const ApiException('No internet', isNetwork: true));
      await tester.enterText(field(0), '123456');
      await tester.enterText(field(1), 'newSecret1');
      await tester.enterText(field(2), 'newSecret1');
      await controller.resetPassword();
      await pumpTransitions(tester);

      when(() => auth.resetPassword(email: any(named: 'email'), code: any(named: 'code'), newPassword: any(named: 'newPassword')))
          .thenAnswer((_) async {});
      await controller.resetPassword();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.LOGIN);
      await settleSnackbars(tester);
    });

    testWidgets('resend: disabled during the countdown, then sends a new code', (tester) async {
      await open(tester, () => const OtpView(), email: 'claire@example.com');
      when(() => auth.forgotPassword(any())).thenAnswer((_) async {});

      expect(find.textContaining('claire@example.com'), findsOneWidget);
      await tapText(tester, 'Resend code');

      verify(() => auth.forgotPassword('claire@example.com')).called(1);
      expect(find.text('A new code was sent to your email.'), findsOneWidget);
      expect(find.text('Resend code in 60s'), findsOneWidget);
      expect(Get.currentRoute, isNot(Routes.OTP)); // no extra navigation

      final button = tester.widget<TextButton>(find.ancestor(of: find.text('Resend code in 60s'), matching: find.byType(TextButton)));
      expect(button.onPressed, isNull);

      await tester.pump(const Duration(seconds: 61));
      expect(find.text('Resend code'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('invalid code / password → validation errors, no request', (tester) async {
      await open(tester, () => const OtpView(), email: 'claire@example.com');
      await tester.enterText(field(0), '123');
      await tester.enterText(field(1), 'short');
      await tester.enterText(field(2), 'other');

      await tapText(tester, 'Reset password');

      expect(find.text('Enter the 6-digit code'), findsOneWidget);
      expect(find.text('Use at least 8 characters'), findsOneWidget);
      expect(find.text('Passwords do not match'), findsOneWidget);
      verifyNever(() => auth.resetPassword(email: any(named: 'email'), code: any(named: 'code'), newPassword: any(named: 'newPassword')));
    });

    testWidgets('reset → login with a success message', (tester) async {
      await open(tester, () => const OtpView(), email: ' claire@example.com ');
      when(() => auth.resetPassword(email: any(named: 'email'), code: any(named: 'code'), newPassword: any(named: 'newPassword')))
          .thenAnswer((_) async {});
      await tester.enterText(field(0), '123456');
      await tester.enterText(field(1), 'newSecret1');
      await tester.enterText(field(2), 'newSecret1');

      await tapText(tester, 'Reset password');

      verify(() => auth.resetPassword(email: 'claire@example.com', code: '123456', newPassword: 'newSecret1')).called(1);
      expect(Get.currentRoute, Routes.LOGIN);
      expect(find.text('Password updated. Sign in with your new password.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('server field errors are shown under the fields', (tester) async {
      await open(tester, () => const OtpView(), email: 'claire@example.com');
      when(() => auth.resetPassword(email: any(named: 'email'), code: any(named: 'code'), newPassword: any(named: 'newPassword')))
          .thenThrow(ApiException.fromBody({
            'message': 'Validation failed',
            'errors': [
              {'field': 'code', 'message': 'Invalid or expired code'},
            ],
          }, statusCode: 400));
      await tester.enterText(field(0), '654321');
      await tester.enterText(field(1), 'newSecret1');
      await tester.enterText(field(2), 'newSecret1');

      await tapText(tester, 'Reset password');

      expect(controller.fieldErrors, {'code': 'Invalid or expired code'});
      expect(find.text('Invalid or expired code'), findsOneWidget);
      expect(find.text('Validation failed'), findsNothing);
      expect(controller.isResetting.value, isFalse);
      expect(Get.currentRoute, isNot(Routes.LOGIN));
    });

    testWidgets('other server error → snackbar', (tester) async {
      await open(tester, () => const OtpView(), email: 'claire@example.com');
      when(() => auth.resetPassword(email: any(named: 'email'), code: any(named: 'code'), newPassword: any(named: 'newPassword')))
          .thenThrow(const ApiException('Invalid or expired code', statusCode: 400));
      await tester.enterText(field(0), '654321');
      await tester.enterText(field(1), 'newSecret1');
      await tester.enterText(field(2), 'newSecret1');

      await tapText(tester, 'Reset password');

      expect(find.text('Invalid or expired code'), findsOneWidget);
      expect(find.text('Error'), findsNothing); // no generic title: the message says it
      expect(Get.currentRoute, isNot(Routes.LOGIN));
      await settleSnackbars(tester);
    });
  });
}

/// Phone-sized surface (the design size). The test font (Ahem) draws every
/// glyph as a full em square, about twice as wide as the app font, so text is
/// scaled down to keep the auth rows from overflowing.
void phoneScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 0.5;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}
