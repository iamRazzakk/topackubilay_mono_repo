// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get commonContinue => 'Продовжити';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonSave => 'Зберегти';

  @override
  String get commonRetry => 'Спробувати ще раз';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Закрити';

  @override
  String get languageTitle => 'Оберіть мову';

  @override
  String get languageSubtitle => 'Ви зможете змінити її пізніше у профілі.';

  @override
  String get languageMenu => 'Мова';

  @override
  String get languageSaved => 'Мову оновлено';
}
