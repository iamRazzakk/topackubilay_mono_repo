import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../controllers/pending_approval_controller.dart';

class PendingApprovalView extends GetView<PendingApprovalController> {
  const PendingApprovalView({super.key});

  @override
  Widget build(BuildContext context) {
    final rejected = controller.isRejected;
    return Scaffold(
      body: SafeArea(
        // Scrolls when a long message / rejection reason doesn't fit;
        // otherwise fills the screen with the buttons at the bottom.
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  children: [
                    const Spacer(),
                    Container(
                      width: 110.r,
                      height: 110.r,
                      decoration: BoxDecoration(
                        color: (rejected ? AppColors.danger : AppColors.warning)
                            .withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        rejected
                            ? Icons.block_rounded
                            : Icons.hourglass_top_rounded,
                        size: 54.sp,
                        color: rejected ? AppColors.danger : AppColors.warning,
                      ),
                    ),
                    SizedBox(height: 28.h),
                    Text(
                      rejected
                          ? l10n.authApplicationRejected
                          : l10n.authAccountUnderReview,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 21.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      rejected
                          ? l10n.authApplicationNotApproved
                          : l10n.authUnderReviewMessage(
                              controller.user?.firstName ?? '',
                            ),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    Obx(() {
                      final reason = controller.rejectionReason.value;
                      if (!rejected || reason == null || reason.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Container(
                        margin: EdgeInsets.only(top: 16.h),
                        padding: EdgeInsets.all(14.w),
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          l10n.authRejectionReason(reason),
                          style: TextStyle(fontSize: 13.sp),
                        ),
                      );
                    }),
                    const Spacer(),
                    Obx(
                      () => AppButton(
                        label: l10n.authCheckStatus,
                        isLoading: controller.isChecking.value,
                        onPressed: controller.checkStatus,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    AppButton(
                      label: l10n.authLogOut,
                      variant: AppButtonVariant.outline,
                      onPressed: controller.logout,
                    ),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
