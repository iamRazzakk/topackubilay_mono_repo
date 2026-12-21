import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/main_nav_controller.dart';

class MainNavView extends GetView<MainNavController> {
  const MainNavView({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
    final tabs = controller.tabs;
    final current = controller.index.value.clamp(0, tabs.length - 1);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (controller.handleBack()) SystemNavigator.pop();
      },
      child: Scaffold(
        body: IndexedStack(
          index: current,
          children: [
            for (final tab in tabs)
              _LazyTab(
                key: ValueKey(tab.id),
                builder: tab.page,
                active: tab == tabs[current],
              ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: current,
          onDestinationSelected: controller.select,
          height: 66.h,
          backgroundColor: Theme.of(context).cardColor,
          indicatorColor: AppColors.primarySoft,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            for (final tab in tabs)
              NavigationDestination(
                icon: SvgPicture.asset(
                  tab.icon,
                  width: 22.r,
                  height: 22.r,
                  colorFilter: const ColorFilter.mode(
                    AppColors.textMuted,
                    BlendMode.srcIn,
                  ),
                ),
                selectedIcon: SvgPicture.asset(
                  tab.icon,
                  width: 22.r,
                  height: 22.r,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primary,
                    BlendMode.srcIn,
                  ),
                ),
                label: tab.label,
              ),
          ],
        ),
      ),
    );
  });
}

/// Builds a tab the first time it is shown, then keeps it alive.
class _LazyTab extends StatefulWidget {
  const _LazyTab({super.key, required this.builder, required this.active});

  final Widget Function() builder;
  final bool active;

  @override
  State<_LazyTab> createState() => _LazyTabState();
}

class _LazyTabState extends State<_LazyTab> {
  Widget? _child;

  @override
  Widget build(BuildContext context) {
    if (widget.active) _child ??= widget.builder();
    return _child ?? const SizedBox.shrink();
  }
}
