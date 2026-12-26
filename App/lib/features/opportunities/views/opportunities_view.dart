import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../controllers/opportunities_controller.dart';
import 'widgets/opportunity_card.dart';

class OpportunitiesView extends GetView<OpportunitiesController> {
  const OpportunitiesView({super.key});

  /// Filter keys sent to the API, with their labels.
  static Map<String, String> get _filters => {
    'all': l10n.opportunitiesFilterAll,
    'annual_recurring': l10n.opportunitiesAnnualRecurring,
    'dispatch': l10n.opportunitiesDispatch,
  };

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 8.w, 4.h),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() {
                        final name = controller.firstName;
                        return Text(
                          name.isEmpty
                              ? l10n.opportunitiesHello
                              : l10n.opportunitiesHelloName(name),
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        );
                      }),
                      SizedBox(height: 2.h),
                      Text(
                        l10n.opportunitiesSubtitle,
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
                  tooltip: l10n.opportunitiesNotifications,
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
                      padding: EdgeInsetsDirectional.only(end: 8.w),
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
              empty: EmptyState(
                title: l10n.opportunitiesEmptyTitle,
                message: l10n.opportunitiesEmptyMessage,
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
