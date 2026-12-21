import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../controllers/opportunities_controller.dart';
import 'widgets/opportunity_card.dart';

class OpportunitiesView extends GetView<OpportunitiesController> {
  const OpportunitiesView({super.key});

  static const _filters = {
    'all': 'All',
    'annual_recurring': 'Annual recurring',
    'dispatch': 'Dispatch',
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 8.w, 4.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() {
                        final name = controller.firstName;
                        return Text(
                          name.isEmpty ? 'Hello' : 'Hello, $name',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        );
                      }),
                      SizedBox(height: 2.h),
                      Text(
                        'Opportunities along my route',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: controller.openNotifications,
                  icon: const Icon(Icons.notifications_none_rounded),
                  tooltip: 'Notifications',
                ),
              ],
            ),
          ),
          SizedBox(
            height: 48.h,
            child: Obx(() {
              final selected = controller.kind.value;
              return ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                children: [
                  for (final entry in _filters.entries)
                    Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: ChoiceChip(
                        label: Text(entry.value),
                        selected: selected == entry.key,
                        showCheckmark: false,
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.surface,
                        side: BorderSide(
                          color: selected == entry.key
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                        labelStyle: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                          color: selected == entry.key
                              ? Colors.white
                              : AppColors.textPrimary,
                        ),
                        onSelected: (_) => controller.setKind(entry.key),
                      ),
                    ),
                ],
              );
            }),
          ),
          Expanded(
            child: PagedListView(
              list: controller.list,
              empty: const EmptyState(
                title: 'No opportunities right now',
                message: 'New requests near your route will appear here.',
              ),
              itemBuilder: (_, item, _) => OpportunityCard(
                opportunity: item,
                onTap: () => controller.open(item),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
