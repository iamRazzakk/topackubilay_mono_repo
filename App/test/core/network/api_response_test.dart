import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('as* helpers', () {
    test('asMap / asMapOrNull', () {
      expect(asMap({'a': 1}), {'a': 1});
      expect(asMap(null), isEmpty);
      expect(asMap([1]), isEmpty);
      expect(asMapOrNull({'a': 1}), {'a': 1});
      expect(asMapOrNull('x'), isNull);
    });

    test('asMapList keeps only maps', () {
      expect(asMapList([{'a': 1}, 2, null, {'b': 2}]), [{'a': 1}, {'b': 2}]);
      expect(asMapList('x'), isEmpty);
    });

    test('asStringList drops nulls and stringifies', () {
      expect(asStringList(['a', null, 3]), ['a', '3']);
      expect(asStringList(null), isEmpty);
    });

    test('asString / asStringOrNull', () {
      expect(asString(null), '');
      expect(asString(null, 'fb'), 'fb');
      expect(asString(12), '12');
      expect(asStringOrNull(null), isNull);
      expect(asStringOrNull(''), isNull);
      expect(asStringOrNull('x'), 'x');
    });

    test('asDouble / asDoubleOrNull', () {
      expect(asDouble(3), 3.0);
      expect(asDouble('2.5'), 2.5);
      expect(asDouble('abc', 7), 7);
      expect(asDouble(null), 0);
      expect(asDoubleOrNull(null), isNull);
      expect(asDoubleOrNull('1.5'), 1.5);
    });

    test('asInt', () {
      expect(asInt(4), 4);
      expect(asInt(4.9), 4);
      expect(asInt('12'), 12);
      expect(asInt('x', 3), 3);
      expect(asInt(null), 0);
    });

    test('asBool', () {
      expect(asBool(true), isTrue);
      expect(asBool('true'), isTrue);
      expect(asBool('false'), isFalse);
      expect(asBool(1), isTrue);
      expect(asBool(0), isFalse);
      expect(asBool(null, true), isTrue);
    });

    test('asDate parses ISO to local', () {
      final date = asDate('2026-12-21T10:00:00.000Z');
      expect(date, isNotNull);
      expect(date!.isUtc, isFalse);
      expect(date.toUtc(), DateTime.utc(2026, 12, 21, 10));
      expect(asDate(null), isNull);
      expect(asDate('not a date'), isNull);
      expect(asDate(DateTime.utc(2026))!.isUtc, isFalse);
    });
  });

  group('Paginated', () {
    test('fromJson reads items and meta from a fixture', () {
      final page = Paginated.fromJson(loadFixtureMap('jobs_page_customer'), (json) => json['id']);
      expect(page.items, hasLength(1));
      expect(page.page, 1);
      expect(page.limit, 10);
      expect(page.total, 1);
      expect(page.totalPages, 1);
      expect(page.hasMore, isFalse);
      expect(page.isEmpty, isFalse);
    });

    test('hasMore when page < totalPages', () {
      final page = Paginated.fromJson({
        'items': [{'id': 1}],
        'meta': {'page': 2, 'limit': 1, 'total': 3, 'totalPages': 3},
      }, (json) => json['id']);
      expect(page.hasMore, isTrue);
      expect(page.items, [1]);
    });

    test('missing meta falls back to sensible defaults', () {
      final page = Paginated.fromJson({'items': [{'id': 1}, {'id': 2}]}, (json) => json['id']);
      expect(page.page, 1);
      expect(page.limit, 2);
      expect(page.total, 2);
      expect(page.totalPages, 1);
      expect(page.hasMore, isFalse);
    });

    test('empty', () {
      final page = Paginated<int>.empty();
      expect(page.isEmpty, isTrue);
      expect(page.hasMore, isFalse);
      expect(page.total, 0);
    });
  });

  group('CursorPage', () {
    test('fromJson with fixture (no next cursor)', () {
      final page = CursorPage.fromJson(loadFixtureMap('messages_page'), (json) => json['id']);
      expect(page.items, hasLength(3));
      expect(page.nextCursor, isNull);
      expect(page.hasMore, isFalse);
    });

    test('hasMore with a next cursor; empty cursor means none', () {
      expect(CursorPage.fromJson({'items': [], 'nextCursor': 'abc'}, (json) => json).hasMore, isTrue);
      expect(CursorPage.fromJson({'items': [], 'nextCursor': ''}, (json) => json).hasMore, isFalse);
    });
  });
}
