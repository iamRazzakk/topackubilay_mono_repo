import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/content_models.dart';
import '../controllers/subsidy_controller.dart';
import 'widgets/profile_widgets.dart';

class RegionalSubsidyView extends GetView<SubsidyController> {
  const RegionalSubsidyView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Regional subsidy')),
    body: Column(
      children: [
        SizedBox(
          height: 52.h,
          child: Obx(() {
            final selected = controller.region.value;
            return ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
              children: [
                for (final entry in SubsidyController.regions.entries)
                  Padding(
                    padding: EdgeInsets.only(right: 8.w),
                    child: ChoiceChip(
                      label: Text(entry.key),
                      selected: selected == entry.value,
                      onSelected: (_) => controller.selectRegion(entry.value),
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: selected == entry.value
                            ? Colors.white
                            : AppColors.textPrimary,
                      ),
                      showCheckmark: false,
                    ),
                  ),
              ],
            );
          }),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => controller.load(refresh: true),
            child: StateView(
              state: controller.state,
              onRetry: controller.load,
              skeleton: const ListSkeleton(
                count: 5,
                itemHeight: 120,
                showAvatar: false,
              ),
              empty: const EmptyState(
                title: 'No subsidies found',
                message: 'Try another region.',
              ),
              builder: (_) => ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(16.w),
                itemCount: controller.grants.length,
                separatorBuilder: (_, _) => SizedBox(height: 12.h),
                itemBuilder: (_, index) => _GrantCard(
                  grant: controller.grants[index],
                  onLearnMore: () =>
                      controller.learnMore(controller.grants[index]),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class _GrantCard extends StatelessWidget {
  const _GrantCard({required this.grant, required this.onLearnMore});

  final GrantModel grant;
  final VoidCallback onLearnMore;

  @override
  Widget build(BuildContext context) {
    final hasLink = (grant.learnMoreUrl ?? '').isNotEmpty;
    return ProfileCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.savings_outlined,
                  size: 22.sp,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      grant.title,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if ((grant.subtitle ?? '').isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      Text(
                        grant.subtitle!,
                        style: TextStyle(
                          fontSize: 13.sp,
                          height: 1.4,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Up to ${Formatters.euro(grant.amount, compact: true)}',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
              ),
              if ((grant.category ?? '').isNotEmpty && grant.category != 'all')
                Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: StatusChip(
                    label: humanize(grant.category!),
                    color: AppColors.info,
                  ),
                ),
              if (hasLink)
                TextButton(
                  onPressed: onLearnMore,
                  child: const Text('Learn more'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
