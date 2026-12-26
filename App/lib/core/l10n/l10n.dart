import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';

export '../../l10n/app_localizations.dart';

/// The app's translations for the current language, usable anywhere (views,
/// controllers, helpers): `l10n.loginTitle`. Strings live in
/// `lib/l10n/parts/<part>/app_<language>.arb` (see `tool/l10n/merge_arb.mjs`).
///
/// Changing the language ([AppLanguage.apply]) rebuilds the whole app, so
/// views reading `l10n` in `build` pick up the new strings.
AppLocalizations get l10n => lookupAppLocalizations(AppLanguage.current);

/// Supported languages (the language screen lists these) and switching between them.
class AppLanguage {
  AppLanguage._();

  /// Code → name in its own language.
  static const Map<String, String> names = {
    'en': 'English',
    'fr': 'Français',
    'nl': 'Nederlands',
    'de': 'Deutsch',
    'pl': 'Polski',
    'uk': 'Українська',
    'bg': 'Български',
    'ar': 'العربية',
    'tr': 'Türkçe',
    'ro': 'Română',
    'es': 'Español',
    'it': 'Italiano',
    'pt': 'Português',
  };

  static const String fallbackCode = 'en';

  static List<Locale> get supportedLocales => AppLocalizations.supportedLocales;

  static bool isSupported(String? code) => code != null && names.containsKey(code);

  /// The language in use (Get.locale), English when none or unsupported.
  static Locale get current {
    final code = Get.locale?.languageCode;
    return isSupported(code) ? Locale(code!) : const Locale(fallbackCode);
  }

  /// Locale for intl (dates, numbers): `fr`, `nl`, ... English uses `en_IE` (euro, day-first dates).
  static String intlLocale(String code) => code == 'en' ? 'en_IE' : code;

  /// Startup locale from the saved code.
  static Locale initial(String? savedCode) {
    final code = isSupported(savedCode) ? savedCode! : fallbackCode;
    Intl.defaultLocale = intlLocale(code);
    return Locale(code);
  }

  /// Switches the whole app to [code] at once (text, dates, right-to-left for Arabic).
  static Future<void> apply(String code) async {
    if (!isSupported(code)) return;
    Intl.defaultLocale = intlLocale(code);
    await Get.updateLocale(Locale(code));
  }
}
