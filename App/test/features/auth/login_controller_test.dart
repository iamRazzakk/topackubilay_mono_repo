import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/constants/app_strings.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/features/auth/controllers/login_controller.dart';
import 'package:topackubilay/features/auth/views/login_view.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockAuthRepository auth;
  late MockSessionService session;
  late MockStorageService storage;
  late LoginController controller;

  final customerSession = AuthSession.fromJson(loadFixtureMap('auth_session_customer'));
  final employeeSession = AuthSession.fromJson(loadFixtureMap('auth_session_employee'));
  final pendingSession = AuthSession.fromJson(loadFixtureMap('auth_session_technician_pending'));

  setUpAll(registerFallbacks);
  tearDown(Get.reset);

  Finder field(int index) => find.byType(TextFormField).at(index);

  /// Opens the real login screen on top of the harness.
  Future<void> open(WidgetTester tester, {String? rememberedEmail}) async {
    phoneScreen(tester);
    await pumpRouterHarness(tester, initialRoute: Routes.LOGIN);
    auth = MockAuthRepository();
    session = fakeSession();
    storage = inMemoryStorage();
    if (rememberedEmail != null) await storage.saveRememberedEmail(rememberedEmail);
    controller = Get.put(LoginController(auth, session, storage));
    Get.to(() => const LoginView());
    await pumpTransitions(tester);
  }

  Future<void> fill(WidgetTester tester, {String email = 'claire@example.com', String password = 'secret123'}) async {
    await tester.enterText(field(0), email);
    await tester.enterText(field(1), password);
  }

  Future<void> tapSignIn(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await pumpTransitions(tester);
  }

  testWidgets('prefills the remembered email', (tester) async {
    await open(tester, rememberedEmail: 'saved@example.com');
    expect(controller.emailController.text, 'saved@example.com');
    expect(find.text('saved@example.com'), findsOneWidget);
  });

  group('validation', () {
    testWidgets('empty form shows errors and does not call the server', (tester) async {
      await open(tester);

      await tapSignIn(tester);

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
      verifyNever(() => auth.login(email: any(named: 'email'), password: any(named: 'password')));
    });

    testWidgets('invalid email', (tester) async {
      await open(tester);
      await fill(tester, email: 'not-an-email');

      await tapSignIn(tester);

      expect(find.text('Enter a valid email address'), findsOneWidget);
      verifyNever(() => auth.login(email: any(named: 'email'), password: any(named: 'password')));
    });
  });

  testWidgets('success: starts the session, remembers the email, goes to main', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenAnswer((_) async => customerSession);
    await fill(tester, email: '  claire@example.com ');

    await tapSignIn(tester);

    verify(() => auth.login(email: 'claire@example.com', password: 'secret123')).called(1);
    verify(() => storage.saveRememberedEmail('claire@example.com')).called(1);
    verify(() => session.start(customerSession)).called(1);
    expect(session.currentUser.value?.id, customerSession.user.id);
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('remember me off → the remembered email is cleared', (tester) async {
    await open(tester, rememberedEmail: 'old@example.com');
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenAnswer((_) async => customerSession);
    await fill(tester);
    await tester.ensureVisible(find.byType(Checkbox));
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(controller.rememberMe.value, isFalse);

    await controller.login();
    await pumpTransitions(tester);

    verify(() => storage.saveRememberedEmail(null)).called(1);
    expect(storage.rememberedEmail, isNull);
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('pending technician → pending approval', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenAnswer((_) async => pendingSession);
    await fill(tester);

    await controller.login();
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.PENDING_APPROVAL);
  });

  testWidgets('employee with a temporary password → main, then forced password change', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenAnswer((_) async => employeeSession);
    await fill(tester);

    await controller.login();
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.PASSWORD_MANAGE);
    expect(Get.arguments, {'forced': true});
  });

  testWidgets('server field errors are shown under the fields, no snackbar', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenThrow(validationError({
          'email': 'No account with this email',
          'password': 'Too short',
        }));
    await fill(tester);

    await tapSignIn(tester);

    expect(controller.fieldErrors, {'email': 'No account with this email', 'password': 'Too short'});
    expect(find.text('No account with this email'), findsOneWidget);
    expect(find.text('Too short'), findsOneWidget);
    expect(find.text('Validation failed'), findsNothing);
    expect(controller.isLoading.value, isFalse);
    verifyNever(() => session.start(any()));
    expect(Get.currentRoute, isNot(Routes.MAIN));
  });

  testWidgets('field errors are cleared on the next attempt', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenThrow(validationError({'email': 'Bad email'}));
    await fill(tester);
    await controller.login();
    await tester.pump();
    expect(controller.fieldErrors, isNotEmpty);

    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenAnswer((_) async => customerSession);
    await controller.login();
    await pumpTransitions(tester);

    expect(controller.fieldErrors, isEmpty);
    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('wrong credentials → error snackbar with the server message', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenThrow(const ApiException('Invalid email or password', statusCode: 401));
    await fill(tester);

    await tapSignIn(tester);

    expect(find.text('Invalid email or password'), findsOneWidget);
    expect(find.text('Error'), findsNothing); // no generic title: the message says it
    expect(controller.isLoading.value, isFalse);
    verifyNever(() => session.start(any()));
    verifyNever(() => storage.saveRememberedEmail(any()));
    await settleSnackbars(tester);
  });

  testWidgets('offline → "No connection" snackbar', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenThrow(const ApiException(AppStrings.noInternet, isNetwork: true));
    await fill(tester);

    await controller.login();
    await pumpTransitions(tester);

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text(AppStrings.noInternet), findsOneWidget);
    await settleSnackbars(tester);
  });

  testWidgets('can retry after a network error', (tester) async {
    await open(tester);
    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenThrow(const ApiException(AppStrings.noInternet, isNetwork: true));
    await fill(tester);
    await controller.login();
    await pumpTransitions(tester);

    when(() => auth.login(email: any(named: 'email'), password: any(named: 'password'))).thenAnswer((_) async => customerSession);
    await controller.login();
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.MAIN);
    await settleSnackbars(tester);
  });
}

/// A 400 the way the backend sends it (`errors: [{ field, message }]`).
ApiException validationError(Map<String, String> fields) => ApiException.fromBody({
      'success': false,
      'message': 'Validation failed',
      'errors': [for (final entry in fields.entries) {'field': entry.key, 'message': entry.value}],
    }, statusCode: 400);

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
