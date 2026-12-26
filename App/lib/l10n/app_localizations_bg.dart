// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get commonContinue => 'Продължи';

  @override
  String get commonCancel => 'Отказ';

  @override
  String get commonSave => 'Запази';

  @override
  String get commonRetry => 'Опитай отново';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDismiss => 'Затвори';

  @override
  String get languageTitle => 'Изберете език';

  @override
  String get languageSubtitle =>
      'Можете да го промените по-късно в профила си.';

  @override
  String get languageMenu => 'Език';

  @override
  String get languageSaved => 'Езикът е обновен';
}
