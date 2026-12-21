import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/utils/paged_list.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  Paginated<int> page(List<int> items, int number, int totalPages, {int? total}) =>
      Paginated(items: items, page: number, limit: items.length, total: total ?? items.length * totalPages, totalPages: totalPages);

  test('refresh loads page 1', () async {
    final calls = <int>[];
    final list = PagedList<int>((number) async {
      calls.add(number);
      return page([1, 2], 1, 3, total: 6);
    });
    await list.refresh();
    expect(calls, [1]);
    expect(list.items, [1, 2]);
    expect(list.hasMore.value, isTrue);
    expect(list.total.value, 6);
    expect(list.state.isSuccess, isTrue);
  });

  test('refresh with no items → empty', () async {
    final list = PagedList<int>((_) async => pageOf<int>([]));
    await list.refresh();
    expect(list.state.isEmpty, isTrue);
    expect(list.hasMore.value, isFalse);
  });

  test('refresh error → state error', () async {
    final list = PagedList<int>((_) async => throw const ApiException('Down', statusCode: 503));
    await list.refresh();
    expect(list.state.isError, isTrue);
    expect(list.state.errorMessage.value, 'Down');
  });

  test('silent refresh keeps content visible', () async {
    final completer = Completer<Paginated<int>>();
    var first = true;
    final list = PagedList<int>((_) {
      if (first) {
        first = false;
        return Future.value(page([1], 1, 1));
      }
      return completer.future;
    });
    await list.refresh();
    final future = list.refresh(silent: true);
    expect(list.state.isSuccess, isTrue);
    completer.complete(page([9], 1, 1));
    await future;
    expect(list.items, [9]);
  });

  test('loadMore appends next page until hasMore is false', () async {
    final calls = <int>[];
    final list = PagedList<int>((number) async {
      calls.add(number);
      return page([number * 10, number * 10 + 1], number, 2);
    });
    await list.refresh();
    await list.loadMore();
    expect(calls, [1, 2]);
    expect(list.items, [10, 11, 20, 21]);
    expect(list.hasMore.value, isFalse);
    await list.loadMore();
    expect(calls, [1, 2]);
    expect(list.isLoadingMore.value, isFalse);
  });

  test('loadMore does nothing while already loading more', () async {
    final pending = Completer<Paginated<int>>();
    final calls = <int>[];
    final list = PagedList<int>((number) {
      calls.add(number);
      return number == 1 ? Future.value(page([1], 1, 3)) : pending.future;
    });
    await list.refresh();
    final first = list.loadMore();
    expect(list.isLoadingMore.value, isTrue);
    await list.loadMore();
    expect(calls, [1, 2]);
    pending.complete(page([2], 2, 3));
    await first;
    expect(list.items, [1, 2]);
    expect(list.hasMore.value, isTrue);
  });

  test('loadMore does nothing while the first page is loading', () async {
    final pending = Completer<Paginated<int>>();
    final calls = <int>[];
    final list = PagedList<int>((number) {
      calls.add(number);
      return pending.future;
    });
    list.hasMore.value = true;
    final refreshing = list.refresh();
    await list.loadMore();
    expect(calls, [1]);
    pending.complete(page([1], 1, 1));
    await refreshing;
  });

  test('stale refresh result is ignored', () async {
    final first = Completer<Paginated<int>>();
    final second = Completer<Paginated<int>>();
    var call = 0;
    final list = PagedList<int>((_) => ++call == 1 ? first.future : second.future);
    final a = list.refresh();
    final b = list.refresh();
    second.complete(page([2], 1, 1));
    await b;
    first.complete(page([1], 1, 1));
    await a;
    expect(list.items, [2]);
  });

  test('stale loadMore result is ignored after a refresh', () async {
    final more = Completer<Paginated<int>>();
    var refreshes = 0;
    final list = PagedList<int>((number) {
      if (number == 1) {
        refreshes++;
        return Future.value(page([refreshes * 100], 1, 2));
      }
      return more.future;
    });
    await list.refresh();
    final loading = list.loadMore();
    await list.refresh();
    more.complete(page([999], 2, 2));
    await loading;
    expect(list.items, [200]);
    expect(list.isLoadingMore.value, isFalse);
  });

  testWidgets('loadMore error shows a snackbar and keeps items', (tester) async {
    await pumpRouterHarness(tester);
    final list = PagedList<int>((number) async {
      if (number == 1) return page([1], 1, 2);
      throw const ApiException('Could not load more', statusCode: 500);
    });
    await list.refresh();
    await list.loadMore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Could not load more'), findsOneWidget);
    expect(list.items, [1]);
    expect(list.hasMore.value, isTrue);
    expect(list.isLoadingMore.value, isFalse);
    await settleSnackbars(tester);
    expect(find.byType(Scaffold), findsWidgets);
  });

  group('local edits', () {
    late PagedList<int> list;

    setUp(() async {
      list = PagedList<int>((_) async => page([1, 2, 3], 1, 1));
      await list.refresh();
    });

    test('replaceWhere swaps a matching item', () {
      list.replaceWhere((item) => item == 2, 20);
      expect(list.items, [1, 20, 3]);
      list.replaceWhere((item) => item == 99, 0);
      expect(list.items, [1, 20, 3]);
    });

    test('removeWhere removes and decrements total; empty when none left', () {
      list.removeWhere((item) => item == 1);
      expect(list.items, [2, 3]);
      expect(list.total.value, 2);
      expect(list.state.isSuccess, isTrue);
      list.removeWhere((item) => item > 1);
      expect(list.items, isEmpty);
      expect(list.total.value, 1);
      expect(list.state.isEmpty, isTrue);
      list.removeWhere((_) => true);
      list.removeWhere((_) => true);
      expect(list.total.value, 0);
    });

    test('prepend inserts first, increments total and leaves empty state', () {
      list.removeWhere((_) => true);
      expect(list.state.isEmpty, isTrue);
      list.prepend(7);
      expect(list.items, [7]);
      expect(list.state.isSuccess, isTrue);
      list.prepend(8);
      expect(list.items, [8, 7]);
    });
  });
}
