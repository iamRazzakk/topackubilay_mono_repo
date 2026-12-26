import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/artisan_models.dart';
import '../../../data/models/review_models.dart';
import '../controllers/artisan_details_controller.dart';
import 'widgets/artisan_widgets.dart';

/// Technician / company public profile: services, old projects, reviews.
class ArtisanDetailsView extends GetView<ArtisanDetailsController> {
  const ArtisanDetailsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Obx(
        () => Text(
          controller.detail.value?.name ??
              (controller.isCompany
                  ? l10n.artisanCompany
                  : l10n.artisanTechnician),
        ),
      ),
      actions: [
        Obx(
          () => IconButton(
            tooltip: l10n.artisanChat,
            onPressed:
                controller.detail.value == null ||
                    controller.isStartingChat.value
                ? null
                : controller.startChat,
            icon: const Icon(Icons.chat_bubble_outline_rounded),
          ),
        ),
      ],
    ),
    body: StateView(
      state: controller.state,
      onRetry: controller.load,
      skeleton: const ArtisanDetailsSkeleton(),
      builder: (_) => Obx(() {
        final detail = controller.detail.value;
        if (detail == null) return const SizedBox.shrink();
        return DefaultTabController(
          length: 3,
          child: NestedScrollView(
            headerSliverBuilder: (_, _) => [
              SliverToBoxAdapter(
                child: _ProfileHeader(
                  detail: detail,
                  isCompany: controller.isCompany,
                ),
              ),
              SliverPersistentHeader(pinned: true, delegate: _TabBarDelegate()),
            ],
            body: TabBarView(
              children: [
                _ServicesTab(detail: detail),
                PagedListView<ArtisanProject>(
                  list: controller.projects,
                  empty: EmptyState(title: l10n.artisanNoProjects),
                  itemBuilder: (_, project, _) => _ProjectCard(
                    project: project,
                    onTap: () => controller.openProject(project),
                  ),
                ),
                PagedListView<ReviewModel>(
                  list: controller.reviews,
                  empty: EmptyState(title: l10n.artisanNoReviews),
                  itemBuilder: (_, review, _) => _ReviewCard(review: review),
                ),
              ],
            ),
          ),
        );
      }),
    ),
    bottomNavigationBar: Obx(
      () => controller.detail.value == null
          ? const SizedBox.shrink()
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
                child: AppButton(
                  label: l10n.artisanChatRequestQuote,
                  icon: Icons.chat_rounded,
                  isLoading: controller.isStartingChat.value,
                  onPressed: controller.startChat,
                ),
              ),
            ),
    ),
  );
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.detail, required this.isCompany});

  final ArtisanDetail detail;
  final bool isCompany;

  String get _subtitle {
    final category =
        detail.category ??
        (detail.categories.isEmpty
            ? null
            : detail.categories.map((c) => c.name).join(', '));
    return category ??
        (isCompany ? l10n.artisanCompany : l10n.artisanTechnician);
  }

  String get _hours {
    if (detail.openHour == null && detail.closeHour == null) {
      return isCompany ? l10n.artisanHoursAlways : '—';
    }
    return '${Formatters.hourMinute(detail.openHour)} – ${Formatters.hourMinute(detail.closeHour)}';
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
    child: Column(
      children: [
        AppAvatar(url: detail.avatar, name: detail.name, size: 88.r),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                detail.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            if (detail.isVerified) ...[
              SizedBox(width: 6.w),
              const VerifiedBadge(size: 18),
            ],
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          _subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
        ),
        SizedBox(height: 8.h),
        RatingLabel(
          average: detail.rating.average,
          count: detail.rating.count,
          size: 14,
        ),
        SizedBox(height: 16.h),
        Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: artisanCardDecoration(),
          child: Row(
            children: [
              _Stat(value: '${detail.inQueue}', label: l10n.artisanInQueue),
              const _StatDivider(),
              _Stat(
                value: '${detail.projectsCompleted}',
                label: l10n.artisanProjectsDone,
              ),
              const _StatDivider(),
              _Stat(value: _hours, label: l10n.artisanOpenHours),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: artisanCardDecoration(),
          child: Column(
            children: [
              _InfoRow(
                icon: Icons.euro_rounded,
                label: l10n.artisanPriceFromLabel,
                value: detail.priceFrom == null
                    ? '—'
                    : Formatters.hourly(detail.priceFrom),
                highlight: true,
              ),
              if (detail.dispatchZoneKm != null)
                _InfoRow(
                  icon: Icons.radar_rounded,
                  label: l10n.artisanDispatchZone,
                  value: Formatters.distance(detail.dispatchZoneKm),
                ),
              if (detail.distanceKm != null)
                _InfoRow(
                  icon: Icons.near_me_outlined,
                  label: l10n.artisanDistance,
                  value: Formatters.distance(detail.distanceKm),
                ),
              if (detail.phone != null)
                _InfoRow(
                  icon: Icons.phone_outlined,
                  label: l10n.artisanPhone,
                  value: detail.phone!,
                ),
              if (detail.email != null)
                _InfoRow(
                  icon: Icons.mail_outline_rounded,
                  label: l10n.artisanEmail,
                  value: detail.email!,
                ),
            ],
          ),
        ),
        if (detail.bio != null && detail.bio!.trim().isNotEmpty) ...[
          SizedBox(height: 12.h),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              detail.bio!,
              style: TextStyle(
                fontSize: 13.sp,
                height: 1.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          label,
          style: TextStyle(fontSize: 11.sp, color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 30.h, color: AppColors.border);
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 5.h),
    child: Row(
      children: [
        Icon(icon, size: 18.sp, color: AppColors.textMuted),
        SizedBox(width: 10.w),
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: highlight ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    ),
  );
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 48;

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => Container(
    color: AppColors.background,
    child: TabBar(
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorColor: AppColors.primary,
      tabs: [
        Tab(text: l10n.artisanTabServices),
        Tab(text: l10n.artisanTabOldProjects),
        Tab(text: l10n.artisanTabReviews),
      ],
    ),
  );

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class _ServicesTab extends StatelessWidget {
  const _ServicesTab({required this.detail});

  final ArtisanDetail detail;

  @override
  Widget build(BuildContext context) {
    if (detail.services.isEmpty) {
      return EmptyState(title: l10n.artisanNoServices);
    }
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: detail.services.length,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (_, index) {
        final service = detail.services[index];
        final levelColor = service.isEmergency
            ? AppColors.danger
            : AppColors.success;
        return Container(
          padding: EdgeInsets.all(14.w),
          decoration: artisanCardDecoration(),
          child: Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  service.isEmergency
                      ? Icons.bolt_rounded
                      : Icons.handyman_rounded,
                  color: AppColors.primary,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: levelColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        service.isEmergency
                            ? l10n.artisanEmergency
                            : l10n.artisanRegular,
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: levelColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    l10n.artisanFromLower,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Text(
                    Formatters.hourly(service.price),
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.onTap});

  final ArtisanProject project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Ink(
        padding: EdgeInsets.all(10.w),
        decoration: artisanCardDecoration(),
        child: Row(
          children: [
            AppNetworkImage(
              url: project.photos.isEmpty ? null : project.photos.first,
              width: 72.r,
              height: 72.r,
              radius: 10.r,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    l10n.artisanCompletedOn(
                      Formatters.date(project.completedAt),
                    ),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      if (project.rating != null)
                        RatingLabel(average: project.rating!, size: 12),
                      const Spacer(),
                      Text(
                        l10n.artisanViewDetails,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review});

  final ReviewModel review;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(12.w),
    decoration: artisanCardDecoration(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppAvatar(
              url: review.author.avatar,
              name: review.author.name,
              size: 38.r,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.author.name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  StarRow(rating: review.rating, size: 14),
                ],
              ),
            ),
            Text(
              Formatters.relative(review.createdAt),
              style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
            ),
          ],
        ),
        if (review.text != null && review.text!.trim().isNotEmpty) ...[
          SizedBox(height: 8.h),
          Text(
            review.text!,
            style: TextStyle(
              fontSize: 13.sp,
              height: 1.45,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    ),
  );
}
