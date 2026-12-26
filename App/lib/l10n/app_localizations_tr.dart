// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get commonContinue => 'Devam';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonDismiss => 'Kapat';

  @override
  String get languageTitle => 'Dilinizi seçin';

  @override
  String get languageSubtitle =>
      'Daha sonra profilinizden değiştirebilirsiniz.';

  @override
  String get languageMenu => 'Dil';

  @override
  String get languageSaved => 'Dil güncellendi';
}
