import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../utils/paged_list.dart';
import 'app_loader.dart';
import 'state_view.dart';

/// Pull-to-refresh list with infinite scroll over a [PagedList].
class PagedListView<T> extends StatelessWidget {
  const PagedListView({
    super.key,
    required this.list,
    required this.itemBuilder,
    this.skeleton,
    this.empty,
    this.padding,
    this.separator,
    this.header,
  });

  final PagedList<T> list;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? skeleton;
  final Widget? empty;
  final EdgeInsetsGeometry? padding;
  final Widget? separator;
  final Widget? header;

  @override
  Widget build(BuildContext context) => RefreshIndicator(
        onRefresh: () => list.refresh(silent: true),
        child: StateView(
          state: list.state,
          onRetry: list.refresh,
          skeleton: skeleton,
          empty: empty,
          builder: (_) => NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 200) list.loadMore();
              return false;
            },
            child: Obx(() {
              final items = list.items;
              final loadingMore = list.isLoadingMore.value;
              final offset = header == null ? 0 : 1;
              return ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: padding ?? EdgeInsets.all(16.w),
                itemCount: items.length + offset + 1,
                separatorBuilder: (_, _) => separator ?? SizedBox(height: 12.h),
                itemBuilder: (context, index) {
                  if (header != null && index == 0) return header!;
                  final itemIndex = index - offset;
                  if (itemIndex == items.length) {
                    return loadingMore
                        ? Padding(padding: EdgeInsets.all(12.h), child: const AppLoader(size: 22))
                        : const SizedBox.shrink();
                  }
                  return itemBuilder(context, items[itemIndex], itemIndex);
                },
              );
            }),
          ),
        ),
      );
}
