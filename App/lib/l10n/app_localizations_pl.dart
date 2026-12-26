// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get commonContinue => 'Dalej';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonRetry => 'Spróbuj ponownie';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Zamknij';

  @override
  String get languageTitle => 'Wybierz język';

  @override
  String get languageSubtitle => 'Możesz to później zmienić w swoim profilu.';

  @override
  String get languageMenu => 'Język';

  @override
  String get languageSaved => 'Zaktualizowano język';
}
