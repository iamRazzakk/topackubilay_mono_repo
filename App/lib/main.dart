// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'core/constants/app_strings.dart';
import 'core/constants/storage_keys.dart';
import 'core/l10n/l10n.dart';
import 'core/services/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/system_bar_inset.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Optimize ImageCache size for smooth 60+ FPS scrolling without memory spikes
  PaintingBinding.instance.imageCache.maximumSizeBytes = 100 * 1024 * 1024;
  PaintingBinding.instance.imageCache.maximumSize = 100;
  // Poppins ships in assets/google_fonts/, so never download fonts at runtime
  // (a late font swap re-lays out every visible Text and causes jank).
  GoogleFonts.config.allowRuntimeFetching = false;
  await GetStorage.init();
  await initializeDateFormatting(); // month/weekday names for all 13 languages
  await Get.putAsync<StorageService>(() => StorageService().init(), permanent: true);
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, _) => GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: GetMaterialApp(
          title: AppStrings.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _savedThemeMode(),
          // 13 languages; Arabic switches the layout to right-to-left.
          locale: AppLanguage.initial(Get.find<StorageService>().languageCode),
          fallbackLocale: const Locale(AppLanguage.fallbackCode),
          supportedLocales: AppLanguage.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialBinding: InitialBinding(),
          initialRoute: Routes.SPLASH,
          getPages: AppPages.pages,
          unknownRoute: AppPages.notFoundPage,
          defaultTransition: Transition.cupertino,
          // Never draw under the phone's navigation bar / home indicator.
          builder: SystemBarInset.builder,
        ),
      ),
    );
  }

  ThemeMode _savedThemeMode() {
    final isDark = GetStorage().read<bool>(StorageKeys.themeMode);
    if (isDark == null) return ThemeMode.light;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }
}
