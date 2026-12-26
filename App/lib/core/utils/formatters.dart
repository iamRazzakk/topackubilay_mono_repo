import 'package:intl/intl.dart';

import '../l10n/l10n.dart';

/// Euro, dates, chat times, ratings. Amounts from the API are euros.
///
/// Language-aware: formats follow `Intl.defaultLocale` (set by [AppLanguage];
/// English uses `en_IE`). English keeps the fixed patterns below
/// ("21 Dec 2026", "21/12/2026"); other languages use their own date order
/// and separators ("21 déc. 2026", "21.12.2026", "1 450,00 €").
class Formatters {
  Formatters._();

  static const String _english = 'en_IE';

  /// Formats are built once per locale and pattern, then reused.
  static final Map<String, NumberFormat> _numbers = {};
  static final Map<String, DateFormat> _dates = {};

  /// The intl locale in use (`en_IE` when none is set, e.g. in tests).
  static String get _locale {
    final locale = Intl.defaultLocale;
    return locale == null || locale.isEmpty ? _english : locale;
  }

  static bool get _isEnglish => _locale.startsWith('en');

  /// Date locale: the current one when its month/weekday names are loaded, else English.
  static String? get _dateLocale {
    if (_isEnglish) return null;
    final locale = _locale;
    return DateFormat.localeExists(locale) ? locale : null;
  }

  static NumberFormat _number(String key, NumberFormat Function(String locale) build) {
    final locale = _locale;
    return _numbers.putIfAbsent('$locale|$key', () => build(locale));
  }

  /// [english] is the pattern used in English; [other] builds the format for other languages.
  static DateFormat _date(String english, [DateFormat Function(String locale)? other]) {
    final locale = _dateLocale;
    if (locale == null || other == null) {
      return _dates.putIfAbsent('${locale ?? ''}|$english', () => DateFormat(english, locale));
    }
    return _dates.putIfAbsent('$locale|*$english', () => other(locale));
  }

  /// €1,450.00 (whole amounts drop the cents when [compact]).
  static String euro(num? amount, {bool compact = false}) {
    final value = amount ?? 0;
    if (compact && value == value.roundToDouble()) {
      return _number('euro0', (locale) => NumberFormat.currency(locale: locale, symbol: '€', decimalDigits: 0)).format(value);
    }
    return _number('euro2', (locale) => NumberFormat.currency(locale: locale, symbol: '€', decimalDigits: 2)).format(value);
  }

  /// €65/hr
  static String hourly(num? amount) => l10n.coreHourly(euro(amount, compact: true));

  /// 21 Dec 2026
  static String date(DateTime? value) => value == null ? '—' : _date('d MMM yyyy', DateFormat.yMMMd).format(value);

  /// 21/12/2026
  static String dateNumeric(DateTime? value) =>
      value == null ? '—' : _date('dd/MM/yyyy', (locale) => DateFormat.yMd(locale)).format(value);

  /// 21 Dec 2026, 14:05
  static String dateTime(DateTime? value) =>
      value == null ? '—' : _date('d MMM yyyy, HH:mm', (locale) => DateFormat.yMMMd(locale).add_Hm()).format(value);

  /// 14:05
  static String time(DateTime? value) => value == null ? '' : _date('HH:mm').format(value);

  /// December
  static String monthName(int month) => _date('MMMM', DateFormat.LLLL).format(DateTime(2000, month.clamp(1, 12)));

  /// Mon
  static String weekday(DateTime value) => _date('EEE').format(value);

  /// Chat list: 14:05 today, "Yesterday", weekday this week, else 21/12.
  static String chatTime(DateTime? value) {
    if (value == null) return '';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(value.year, value.month, value.day);
    final difference = today.difference(day).inDays;
    if (difference == 0) return time(value);
    if (difference == 1) return l10n.coreYesterday;
    if (difference < 7) return _date('EEEE').format(value);
    return _date('dd/MM', DateFormat.Md).format(value);
  }

  /// "5 min ago", "2 h ago", "3 days ago", else a date.
  static String relative(DateTime? value) {
    if (value == null) return '';
    final difference = DateTime.now().difference(value);
    if (difference.inMinutes < 1) return l10n.coreJustNow;
    if (difference.inMinutes < 60) return l10n.coreMinutesAgo(difference.inMinutes);
    if (difference.inHours < 24) return l10n.coreHoursAgo(difference.inHours);
    if (difference.inDays < 7) return l10n.coreDaysAgo(difference.inDays);
    return date(value);
  }

  /// 4.5
  static String rating(num? value) => _number('0.0', (locale) => NumberFormat('0.0', locale)).format(value ?? 0);

  /// 2.8 km
  static String distance(num? km) {
    if (km == null) return '';
    final value = km < 10 ? _number('0.0', (locale) => NumberFormat('0.0', locale)).format(km) : '${km.round()}';
    return '$value km';
  }

  /// "08:00" from minutes after midnight or "HH:mm" strings.
  static String hourMinute(Object? value) {
    if (value is int) return '${(value ~/ 60).toString().padLeft(2, '0')}:${(value % 60).toString().padLeft(2, '0')}';
    return value?.toString() ?? '—';
  }
}
