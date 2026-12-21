import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/utils/formatters.dart';

void main() {
  test('euro', () {
    expect(Formatters.euro(1450), '€1,450.00');
    expect(Formatters.euro(12.5), '€12.50');
    expect(Formatters.euro(null), '€0.00');
    expect(Formatters.euro(1450, compact: true), '€1,450');
    expect(Formatters.euro(12.5, compact: true), '€12.50');
  });

  test('hourly', () {
    expect(Formatters.hourly(65), '€65/hr');
    expect(Formatters.hourly(65.5), '€65.50/hr');
  });

  test('dates', () {
    final value = DateTime(2026, 12, 21, 14, 5);
    expect(Formatters.date(value), '21 Dec 2026');
    expect(Formatters.dateNumeric(value), '21/12/2026');
    expect(Formatters.dateTime(value), '21 Dec 2026, 14:05');
    expect(Formatters.time(value), '14:05');
    expect(Formatters.date(null), '—');
    expect(Formatters.dateNumeric(null), '—');
    expect(Formatters.dateTime(null), '—');
    expect(Formatters.time(null), '');
  });

  test('monthName clamps, weekday', () {
    expect(Formatters.monthName(12), 'December');
    expect(Formatters.monthName(1), 'January');
    expect(Formatters.monthName(0), 'January');
    expect(Formatters.monthName(13), 'December');
    expect(Formatters.weekday(DateTime(2026, 12, 21)), 'Mon');
  });

  test('chatTime', () {
    final now = DateTime.now();
    expect(Formatters.chatTime(null), '');
    expect(Formatters.chatTime(now), Formatters.time(now));
    final yesterday = DateTime(now.year, now.month, now.day - 1, 12);
    expect(Formatters.chatTime(yesterday), 'Yesterday');
    final threeDaysAgo = DateTime(now.year, now.month, now.day - 3, 12);
    const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    expect(Formatters.chatTime(threeDaysAgo), weekdays[threeDaysAgo.weekday - 1]);
    final old = DateTime(now.year, now.month, now.day - 30, 12);
    expect(Formatters.chatTime(old), '${old.day.toString().padLeft(2, '0')}/${old.month.toString().padLeft(2, '0')}');
  });

  test('relative', () {
    final now = DateTime.now();
    expect(Formatters.relative(null), '');
    expect(Formatters.relative(now.subtract(const Duration(seconds: 10))), 'Just now');
    expect(Formatters.relative(now.subtract(const Duration(minutes: 5, seconds: 2))), '5 min ago');
    expect(Formatters.relative(now.subtract(const Duration(hours: 2, minutes: 1))), '2 h ago');
    expect(Formatters.relative(now.subtract(const Duration(days: 1, minutes: 1))), '1 day ago');
    expect(Formatters.relative(now.subtract(const Duration(days: 3, minutes: 1))), '3 days ago');
    final old = now.subtract(const Duration(days: 10));
    expect(Formatters.relative(old), Formatters.date(old));
  });

  test('rating, distance, hourMinute', () {
    expect(Formatters.rating(4.46), '4.5');
    expect(Formatters.rating(null), '0.0');
    expect(Formatters.distance(2.84), '2.8 km');
    expect(Formatters.distance(12.6), '13 km');
    expect(Formatters.distance(null), '');
    expect(Formatters.hourMinute(480), '08:00');
    expect(Formatters.hourMinute(1085), '18:05');
    expect(Formatters.hourMinute('09:30'), '09:30');
    expect(Formatters.hourMinute(null), '—');
  });
}
