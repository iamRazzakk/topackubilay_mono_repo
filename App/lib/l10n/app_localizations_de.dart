// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get commonContinue => 'Weiter';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Schließen';

  @override
  String get languageTitle => 'Wählen Sie Ihre Sprache';

  @override
  String get languageSubtitle =>
      'Sie können sie später in Ihrem Profil ändern.';

  @override
  String get languageMenu => 'Sprache';

  @override
  String get languageSaved => 'Sprache aktualisiert';
}
