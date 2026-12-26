// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:topackubilay/app/routes/app_routes.dart';

/// Every route name the app navigates to, each rendered as a placeholder
/// page that shows its name. Lets controller tests assert navigation
/// (`Get.currentRoute`) and snackbars without building real screens.
const List<String> allRoutes = [
  Routes.SPLASH,
  Routes.LANGUAGE,
  Routes.CHOOSE_ROLE,
  Routes.REGISTER,
  Routes.LOGIN,
  Routes.FORGOT_PASSWORD,
  Routes.OTP,
  Routes.PENDING_APPROVAL,
  Routes.MAIN,
  Routes.CATEGORIES,
  Routes.ARTISANS,
  Routes.ARTISAN_DETAILS,
  Routes.OLD_PROJECT_DETAILS,
  Routes.TASK_EVIDENCE,
  Routes.TECHNICIAN_EVIDENCE,
  Routes.WORK_DETAILS,
  Routes.CHAT_CONVERSATION,
  Routes.CUSTOMER_PROFILE,
  Routes.EDIT_PROFILE,
  Routes.PASSWORD_MANAGE,
  Routes.REGIONAL_SUBSIDY,
  Routes.PRIVACY_POLICIES,
  Routes.MY_RATING,
  Routes.SUBSCRIPTION,
  Routes.DELETE_ACCOUNT,
  Routes.ASSET_FORM,
  Routes.NOTIFICATIONS,
  Routes.APPEAL_STATUS,
  Routes.EARNINGS,
  Routes.NO_INTERNET,
  Routes.NO_DATA,
  Routes.NOT_FOUND,
];

Future<void> pumpRouterHarness(
  WidgetTester tester, {
  String initialRoute = Routes.SPLASH,
}) async {
  Get.testMode = true;
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, _) => GetMaterialApp(
        initialRoute: initialRoute,
        getPages: [
          for (final route in allRoutes)
            GetPage(
              name: route,
              page: () => Scaffold(body: Center(child: Text('page:$route'))),
            ),
        ],
      ),
    ),
  );
  await tester.pump();
}

/// Runs route transitions without waiting for snackbars to close
/// (`pumpAndSettle` would pump until a snackbar has disappeared).
Future<void> pumpTransitions(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

/// Lets snackbars finish so no timers are pending when the test ends.
Future<void> settleSnackbars(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}
