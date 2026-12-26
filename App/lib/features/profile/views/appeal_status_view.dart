import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/review_models.dart';
import '../controllers/appeal_status_controller.dart';
import 'widgets/profile_widgets.dart';

class AppealStatusView extends GetView<AppealStatusController> {
  const AppealStatusView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(l10n.profileAppealStatusTitle)),
    body: PagedListView<AppealModel>(
      list: controller.appeals,
      empty: EmptyState(
        title: l10n.profileAppealsEmptyTitle,
        message: l10n.profileAppealsEmptyMessage,
      ),
      itemBuilder: (_, appeal, _) => _AppealCard(appeal: appeal),
    ),
  );
}

class _AppealCard extends StatelessWidget {
  const _AppealCard({required this.appeal});

  final AppealModel appeal;

  @override
  Widget build(BuildContext context) => ProfileCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                appealReasonLabel(appeal.category),
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
              ),
            ),
            Flexible(
              child: StatusChip(
                label: appealStatusLabel(appeal.status),
                color: StatusChip.colorFor(appeal.status),
              ),
            ),
          ],
        ),
        SizedBox(height: 4.h),
        Text(
          [
            if (appeal.code.isNotEmpty) appeal.code,
            Formatters.date(appeal.createdAt),
          ].join(' · '),
          style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
        ),
        if ((appeal.description ?? '').isNotEmpty) ...[
          SizedBox(height: 8.h),
          Text(
            appeal.description!,
            style: TextStyle(fontSize: 13.sp, height: 1.4),
          ),
        ],
        if (appeal.reviewRating != null ||
            (appeal.reviewText ?? '').isNotEmpty) ...[
          SizedBox(height: 10.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appeal.reviewCode == null
                      ? l10n.profileReviewLabel
                      : l10n.profileReviewWithCode(appeal.reviewCode!),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (appeal.reviewRating != null) ...[
                  SizedBox(height: 4.h),
                  StarRow(rating: appeal.reviewRating!, size: 14),
                ],
                if ((appeal.reviewText ?? '').isNotEmpty) ...[
                  SizedBox(height: 4.h),
                  Text(
                    appeal.reviewText!,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    ),
  );
}
