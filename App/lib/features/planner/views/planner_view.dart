import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/asset_model.dart';
import '../controllers/planner_controller.dart';
import 'widgets/asset_sheet.dart';
import 'widgets/planner_widgets.dart';

/// Customer bottom tab: registered assets and offers on them.
class PlannerView extends GetView<PlannerController> {
  const PlannerView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Text(l10n.plannerTitle),
      centerTitle: false,
      automaticallyImplyLeading: false,
    ),
    floatingActionButton: FloatingActionButton.extended(
      heroTag: 'planner_add',
      onPressed: controller.addAsset,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add_rounded),
      label: Text(l10n.plannerAddAsset),
    ),
    body: PagedListView<AssetModel>(
      list: controller.assets,
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 96.h),
      skeleton: const _PlannerSkeleton(),
      empty: EmptyState(
        title: l10n.plannerEmptyTitle,
        message: l10n.plannerEmptyMessage,
        actionLabel: l10n.plannerAddAsset,
        onAction: controller.addAsset,
      ),
      itemBuilder: (_, asset, _) => _AssetCard(asset: asset),
    ),
  );
}

class _AssetCard extends GetView<PlannerController> {
  const _AssetCard({required this.asset});

  final AssetModel asset;

  Future<void> _open() async {
    controller.openAsset(asset);
    await Get.bottomSheet<void>(
      AssetSheet(asset: asset),
      isScrollControlled: true,
    );
    controller.closeAsset();
  }

  @override
  Widget build(BuildContext context) {
    final urgencyColor = AppColors.urgency(asset.urgency);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14.r),
        onTap: _open,
        child: Ink(
          decoration: plannerCardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (asset.images.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(14.r),
                  ),
                  child: SizedBox(
                    height: 140.h,
                    child: PageView.builder(
                      itemCount: asset.images.length,
                      itemBuilder: (_, index) => AppNetworkImage(
                        url: asset.images[index],
                        width: double.infinity,
                        height: 140.h,
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: EdgeInsets.all(14.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            asset.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (asset.offersCount > 0)
                          OffersBadge(count: asset.offersCount),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      asset.category?.name ?? l10n.plannerUncategorised,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 6.h,
                      children: [
                        TagChip(
                          label: urgencyTagLabel(asset.urgency),
                          color: urgencyColor,
                          icon: Icons.circle,
                        ),
                        TagChip(
                          label: assetKindLabel(asset.isDispatch),
                          color: AppColors.info,
                          icon: asset.isDispatch
                              ? Icons.flash_on_rounded
                              : Icons.event_repeat_rounded,
                        ),
                        if (asset.targetInspectionDate != null)
                          TagChip(
                            label: Formatters.date(asset.targetInspectionDate),
                            color: AppColors.textSecondary,
                            icon: Icons.calendar_today_rounded,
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
}

class _PlannerSkeleton extends StatelessWidget {
  const _PlannerSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      itemCount: 3,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (_, _) => Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(width: double.infinity, height: 140.h, radius: 14),
            Padding(
              padding: EdgeInsets.all(14.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(width: 180.w, height: 16.h),
                  SizedBox(height: 8.h),
                  SkeletonBox(width: 110.w, height: 12.h),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      SkeletonBox(width: 90.w, height: 22.h, radius: 20),
                      SizedBox(width: 8.w),
                      SkeletonBox(width: 110.w, height: 22.h, radius: 20),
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
