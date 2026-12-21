import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/view_state.dart';
import 'app_shimmer.dart';
import 'empty_state.dart';
import 'error_state_widget.dart';

/// Switches between skeleton / content / empty / error for a [ViewState].
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.state,
    required this.builder,
    required this.onRetry,
    this.skeleton,
    this.empty,
  });

  final ViewState state;
  final WidgetBuilder builder;
  final VoidCallback onRetry;
  final Widget? skeleton;
  final Widget? empty;

  @override
  Widget build(BuildContext context) => Obx(() {
        switch (state.status.value) {
          case ViewStatus.loading:
            return skeleton ?? const ListSkeleton();
          case ViewStatus.empty:
            return empty ?? const EmptyState();
          case ViewStatus.error:
            return ErrorStateWidget(
              message: state.errorMessage.value,
              isNetwork: state.isNetworkError.value,
              onRetry: onRetry,
            );
          case ViewStatus.success:
            return builder(context);
        }
      });
}
