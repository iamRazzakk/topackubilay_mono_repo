import 'package:intl/intl.dart';

/// Euro, dates, chat times, ratings. Amounts from the API are euros.
class Formatters {
  Formatters._();

  static final NumberFormat _euro = NumberFormat.currency(locale: 'en_IE', symbol: '€', decimalDigits: 2);
  static final NumberFormat _euroShort = NumberFormat.currency(locale: 'en_IE', symbol: '€', decimalDigits: 0);

  /// €1,450.00 (whole amounts drop the cents when [compact]).
  static String euro(num? amount, {bool compact = false}) {
    final value = amount ?? 0;
    if (compact && value == value.roundToDouble()) return _euroShort.format(value);
    return _euro.format(value);
  }

  /// €65/hr
  static String hourly(num? amount) => '${euro(amount, compact: true)}/hr';

  /// 21 Dec 2026
  static String date(DateTime? value) => value == null ? '—' : DateFormat('d MMM yyyy').format(value);

  /// 21/12/2026
  static String dateNumeric(DateTime? value) => value == null ? '—' : DateFormat('dd/MM/yyyy').format(value);

  /// 21 Dec 2026, 14:05
  static String dateTime(DateTime? value) => value == null ? '—' : DateFormat('d MMM yyyy, HH:mm').format(value);

  /// 14:05
  static String time(DateTime? value) => value == null ? '' : DateFormat('HH:mm').format(value);

  /// December
  static String monthName(int month) => DateFormat('MMMM').format(DateTime(2000, month.clamp(1, 12)));

  /// Mon
  static String weekday(DateTime value) => DateFormat('EEE').format(value);

  /// Chat list: 14:05 today, "Yesterday", weekday this week, else 21/12.
  static String chatTime(DateTime? value) {
    if (value == null) return '';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(value.year, value.month, value.day);
    final difference = today.difference(day).inDays;
    if (difference == 0) return time(value);
    if (difference == 1) return 'Yesterday';
    if (difference < 7) return DateFormat('EEEE').format(value);
    return DateFormat('dd/MM').format(value);
  }

  /// "5 min ago", "2 h ago", "3 days ago", else a date.
  static String relative(DateTime? value) {
    if (value == null) return '';
    final difference = DateTime.now().difference(value);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes} min ago';
    if (difference.inHours < 24) return '${difference.inHours} h ago';
    if (difference.inDays < 7) return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    return date(value);
  }

  /// 4.5
  static String rating(num? value) => (value ?? 0).toStringAsFixed(1);

  /// 2.8 km
  static String distance(num? km) => km == null ? '' : '${km < 10 ? km.toStringAsFixed(1) : km.round()} km';

  /// "08:00" from minutes after midnight or "HH:mm" strings.
  static String hourMinute(Object? value) {
    if (value is int) return '${(value ~/ 60).toString().padLeft(2, '0')}:${(value % 60).toString().padLeft(2, '0')}';
    return value?.toString() ?? '—';
  }
}
