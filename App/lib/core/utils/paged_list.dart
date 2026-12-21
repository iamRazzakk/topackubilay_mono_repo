import 'package:get/get.dart';

import '../network/api_exception.dart';
import '../network/api_response.dart';
import 'helpers.dart';
import 'view_state.dart';

/// Refresh + infinite scroll over a [Paginated] endpoint.
class PagedList<T> {
  PagedList(this._fetch);

  /// Loads one page (1-based).
  final Future<Paginated<T>> Function(int page) _fetch;

  final RxList<T> items = <T>[].obs;
  final ViewState state = ViewState();
  final RxBool isLoadingMore = false.obs;
  final RxBool hasMore = false.obs;
  final RxInt total = 0.obs;
  int _page = 0;
  int _generation = 0;

  /// Page 1 (shows the skeleton unless [silent]).
  Future<void> refresh({bool silent = false}) {
    final generation = ++_generation;
    return state.run(() async {
      final page = await _fetch(1);
      if (generation != _generation) return items.isEmpty;
      _page = 1;
      items.assignAll(page.items);
      hasMore.value = page.hasMore;
      total.value = page.total;
      return items.isEmpty;
    }, silent: silent);
  }

  /// Next page; call when the user scrolls near the end.
  Future<void> loadMore() async {
    if (!hasMore.value || isLoadingMore.value || state.isLoading) return;
    final generation = _generation;
    isLoadingMore.value = true;
    try {
      final page = await _fetch(_page + 1);
      if (generation != _generation) return;
      _page = page.page;
      items.addAll(page.items);
      hasMore.value = page.hasMore;
      total.value = page.total;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isLoadingMore.value = false;
    }
  }

  /// Local edits after an action (no refetch).
  void replaceWhere(bool Function(T item) test, T updated) {
    final index = items.indexWhere(test);
    if (index != -1) items[index] = updated;
  }

  void removeWhere(bool Function(T item) test) {
    items.removeWhere(test);
    total.value = (total.value - 1).clamp(0, 1 << 31);
    if (items.isEmpty) state.succeed(isEmpty: true);
  }

  void prepend(T item) {
    items.insert(0, item);
    total.value += 1;
    if (state.isEmpty) state.succeed();
  }
}
