import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:topackubilay/core/l10n/l10n.dart';
import 'package:topackubilay/core/theme/app_theme.dart';

/// Overflow ("A RenderFlex overflowed by ...") checks: pump a widget on small
/// phones, in long-text languages, with very long user data, and assert that
/// no FlutterError was reported.

/// Phone sizes (logical pixels) the checks run on.
const List<Size> overflowSizes = [Size(320, 640), Size(360, 780)];

/// Languages whose strings are the longest (plus English as the baseline).
const List<String> overflowLocales = ['de', 'pl', 'fr', 'nl', 'en'];

/// A 220+ character text with spaces.
final String longText = List.filled(
  12,
  'Ontstoppingsdienst Verwarmingsinstallateur',
).join(' ');

/// A long word with no spaces (can't be wrapped, only clipped/ellipsized).
const String longWord =
    'Aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';

/// A long, realistic person / company name.
const String longName =
    'Maximiliaan-Alexander Vandenbroucke-Verhoeven de Schaetzen van Brienen';

/// Pumps [child] (a whole screen, or a card wrapped in a scrollable page)
/// at [size] in [locale] with the app's ScreenUtil design size and theme.
Future<void> pumpForOverflow(
  WidgetTester tester,
  Widget child, {
  Size size = const Size(320, 640),
  String locale = 'de',
  bool wrapInScaffold = false,
  Duration settle = const Duration(milliseconds: 600),
}) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
  Get.testMode = true;
  Intl.defaultLocale = AppLanguage.intlLocale(locale);
  Get.locale = Locale(locale);
  addTearDown(() {
    Get.locale = const Locale('en');
    Intl.defaultLocale = AppLanguage.intlLocale('en');
  });

  final home = wrapInScaffold
      ? Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        )
      : child;

  // Load the bundled Poppins before the first frame so every test measures
  // text with the real app font (not the wider test font).
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, _) =>
          MaterialApp(theme: AppTheme.light, home: const SizedBox()),
    ),
  );
  await tester.runAsync(GoogleFonts.pendingFonts);

  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, _) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: Locale(locale),
        fallbackLocale: const Locale('en'),
        supportedLocales: AppLanguage.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: home,
      ),
    ),
  );
  // Let futures resolve and animations / skeletons settle without waiting
  // forever on infinite animations (shimmers, spinners).
  await tester.runAsync(GoogleFonts.pendingFonts);
  for (var i = 0; i < 6; i++) {
    await tester.pump(settle ~/ 6);
  }
}

/// Fails with the overflow message when any FlutterError was reported.
void expectNoOverflow(WidgetTester tester, {String? reason}) {
  final error = tester.takeException();
  expect(error, isNull, reason: '${reason ?? ''}\n$error');
}

/// Runs [body] for every size × locale combination as separate test cases.
void overflowMatrix(
  String description,
  Future<void> Function(WidgetTester tester, Size size, String locale) body, {
  List<Size> sizes = overflowSizes,
  List<String> locales = overflowLocales,
}) {
  for (final size in sizes) {
    for (final locale in locales) {
      testWidgets(
        '$description [${size.width.toInt()}x${size.height.toInt()} $locale]',
        (tester) => body(tester, size, locale),
      );
    }
  }
}
