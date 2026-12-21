import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/constants/app_strings.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/features/error/views/error_views.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

/// Registers a mocked [SessionService] with GetX (the lifecycle hooks are stubbed).
void putSession(MockSessionService session) {
  when(() => session.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => session.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  Get.put<SessionService>(session);
}

void main() {
  tearDown(Get.reset);

  testWidgets('No internet: Retry restarts from the splash', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.to(() => const NoInternetView());
    await pumpTransitions(tester);

    expect(find.text('No Internet Connection'), findsOneWidget);
    expect(find.text(AppStrings.noInternet), findsOneWidget);
    await tester.tap(find.text(AppStrings.retry));
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.SPLASH);
  });

  testWidgets('Not found: Go To Home → main when signed in', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.SPLASH);
    putSession(fakeSession(user: userFromSession('auth_session_customer')));
    Get.to(() => const NotFoundView());
    await pumpTransitions(tester);

    expect(find.text("We're Unable to Find This Page"), findsOneWidget);
    await tester.tap(find.text(AppStrings.goHome));
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.MAIN);
  });

  testWidgets('No data: Go To Home → login when signed out', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.SPLASH);
    putSession(fakeSession());
    Get.to(() => const NoDataView());
    await pumpTransitions(tester);

    expect(find.text('No data found here yet.'), findsOneWidget);
    await tester.tap(find.text(AppStrings.goHome));
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.LOGIN);
  });

  testWidgets('Go To Home without a session service → login', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.SPLASH);
    Get.to(() => const NotFoundView());
    await pumpTransitions(tester);

    await tester.tap(find.text(AppStrings.goHome));
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.LOGIN);
  });
}
