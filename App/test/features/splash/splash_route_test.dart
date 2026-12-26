import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_client.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/storage_service.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';
import 'package:topackubilay/features/splash/bindings/splash_binding.dart';
import 'package:topackubilay/features/splash/views/splash_view.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import '../profile/test_support.dart';

/// Regression: the real SPLASH route (view + binding) must leave the splash screen.
/// SplashView never reads its controller, so a lazily registered controller was never
/// created and the app stayed on the splash forever.
void main() {
  tearDown(Get.reset);

  testWidgets('real splash route moves on to the next screen', (tester) async {
    Get.testMode = true;
    final storage = inMemoryStorage(languageSelected: false);
    final socket = MockSocketService();
    when(() => socket.disconnect()).thenReturn(null);
    Get.put<StorageService>(withLifecycle(storage));
    Get.put(SessionService(storage, ApiClient(storage, baseUrl: 'http://localhost'), socket));
    Get.put<ProfileRepository>(MockProfileRepository());

    await tester.pumpWidget(ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, _) => GetMaterialApp(
        initialRoute: Routes.SPLASH,
        getPages: [
          GetPage(name: Routes.SPLASH, page: () => const SplashView(), binding: SplashBinding()),
          for (final route in allRoutes.where((route) => route != Routes.SPLASH))
            GetPage(name: route, page: () => Scaffold(body: Text('page:$route'))),
        ],
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    await pumpTransitions(tester);
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.LANGUAGE);
  });
}
