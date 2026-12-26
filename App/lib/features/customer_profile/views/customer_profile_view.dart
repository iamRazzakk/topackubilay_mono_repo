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
import '../controllers/customer_profile_controller.dart';
import 'widgets/customer_review_tile.dart';

class CustomerProfileView extends GetView<CustomerProfileController> {
  const CustomerProfileView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(title: Text(l10n.customerProfileTitle)),
    body: Column(
      children: [
        _Header(controller: controller),
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.customerProfileReviewsHeading,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Obx(
                () => Text(
                  '${controller.reviews.total.value}',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: PagedListView(
            list: controller.reviews,
            empty: EmptyState(
              title: l10n.customerProfileEmptyTitle,
              message: l10n.customerProfileEmptyMessage,
            ),
            itemBuilder: (_, review, _) => CustomerReviewTile(review: review),
          ),
        ),
      ],
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
        child: Obx(
          () => AppButton(
            label: l10n.customerProfileChatQuote,
            icon: Icons.chat_bubble_outline_rounded,
            isLoading: controller.isStartingChat.value,
            onPressed: controller.chat,
          ),
        ),
      ),
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.controller});

  final CustomerProfileController controller;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
    padding: EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14.r),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      children: [
        AppAvatar(name: controller.name, size: 64.r),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.name,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 4.h),
              Obx(() {
                final count = controller.reviews.items.length;
                final average = controller.average;
                return Row(
                  children: [
                    StarRow(rating: average, size: 16),
                    SizedBox(width: 6.w),
                    Flexible(
                      child: Text(
                        count == 0
                            ? l10n.customerProfileNoRatings
                            : '${Formatters.rating(average)} ($count)',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ],
    ),
  );
}
