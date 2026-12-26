import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/state_view.dart';
import '../../artisan/views/widgets/artisan_widgets.dart';
import '../controllers/home_controller.dart';
import 'widgets/category_tile.dart';

/// Customer home bottom tab.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Column(
        children: [
          _Header(controller: controller),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => controller.load(refresh: true),
              child: StateView(
                state: controller.state,
                onRetry: controller.load,
                skeleton: const _HomeSkeleton(),
                empty: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(16.w),
                  children: [
                    _DispatchCard(onTap: controller.openDispatch),
                    SizedBox(height: 24.h),
                    Icon(
                      Icons.home_repair_service_outlined,
                      size: 56.sp,
                      color: AppColors.textMuted,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      l10n.homeNoServices,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.homeEmptyMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                builder: (_) => _HomeContent(controller: controller),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.controller});

  final HomeController controller;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.homeGoodMorning;
    if (hour < 18) return l10n.homeGoodAfternoon;
    return l10n.homeGoodEvening;
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 8.w, 8.h),
    child: Obx(() {
      final name = controller.firstName;
      return Row(
        children: [
          AppAvatar(url: controller.avatar, name: name, size: 44.r),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _greeting,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  name.isEmpty ? l10n.homeWelcome : l10n.homeHiName(name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: controller.openNotifications,
            tooltip: l10n.homeNotifications,
            icon: Badge(
              isLabelVisible: controller.unreadNotifications.value > 0,
              label: Text(
                controller.unreadNotifications.value > 99
                    ? '99+'
                    : '${controller.unreadNotifications.value}',
              ),
              backgroundColor: AppColors.primary,
              child: Icon(
                Icons.notifications_none_rounded,
                size: 26.sp,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      );
    }),
  );
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) => Obx(() {
    final categories = controller.categories.take(6).toList();
    final artisans = controller.recommended.toList();
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
      children: [
        _DispatchCard(onTap: controller.openDispatch),
        if (categories.isNotEmpty) ...[
          SizedBox(height: 24.h),
          _SectionTitle(
            title: l10n.homeServiceCategories,
            action: l10n.homeSeeAll,
            onAction: controller.openAllCategories,
          ),
          SizedBox(height: 12.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
              mainAxisExtent: 128.h,
            ),
            itemBuilder: (_, index) => CategoryTile(
              category: categories[index],
              onTap: () => controller.openCategory(categories[index]),
            ),
          ),
        ],
        if (artisans.isNotEmpty) ...[
          SizedBox(height: 24.h),
          _SectionTitle(
            title: l10n.homeRecommendedArtisans,
            action: l10n.homeViewAll,
            onAction: controller.openArtisans,
          ),
          SizedBox(height: 12.h),
          for (final artisan in artisans) ...[
            ArtisanCard(
              artisan: artisan,
              onTap: () => controller.openArtisan(artisan),
              onChat: () => controller.openArtisan(artisan),
              chatLabel: l10n.homeInquireQuote,
            ),
            SizedBox(height: 12.h),
          ],
        ],
      ],
    );
  });
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.action,
    required this.onAction,
  });

  final String title;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      GestureDetector(
        onTap: onAction,
        child: Text(
          action,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),
    ],
  );
}

/// 24/7 SOS banner → dispatch request form.
class _DispatchCard extends StatelessWidget {
  const _DispatchCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Ink(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primaryDark],
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      l10n.homeService247,
                      style: TextStyle(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    l10n.homeUrgentHelp,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    l10n.homeSosMessage,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      l10n.homeRequestDispatch,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Container(
              width: 64.r,
              height: 64.r,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.sos_rounded, color: Colors.white, size: 36.sp),
            ),
          ],
        ),
      ),
    ),
  );
}

class _HomeSkeleton extends StatelessWidget {
  const _HomeSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
      children: [
        SkeletonBox(width: double.infinity, height: 150.h, radius: 16),
        SizedBox(height: 24.h),
        SkeletonBox(width: 160.w, height: 16.h),
        SizedBox(height: 12.h),
        Row(
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) SizedBox(width: 10.w),
              Expanded(child: SkeletonBox(height: 128.h, radius: 14)),
            ],
          ],
        ),
        SizedBox(height: 24.h),
        SkeletonBox(width: 180.w, height: 16.h),
        SizedBox(height: 12.h),
        for (var i = 0; i < 3; i++) ...[
          SkeletonBox(width: double.infinity, height: 84.h, radius: 14),
          SizedBox(height: 12.h),
        ],
      ],
    ),
  );
}
