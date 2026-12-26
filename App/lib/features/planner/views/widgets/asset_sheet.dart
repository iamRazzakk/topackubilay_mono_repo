import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/view_state.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../data/models/asset_model.dart';
import '../../controllers/planner_controller.dart';
import 'planner_widgets.dart';

/// Bottom sheet: asset details + offers (accept & pay, chat), edit, delete.
class AssetSheet extends GetView<PlannerController> {
  const AssetSheet({super.key, required this.asset});

  final AssetModel asset;

  @override
  Widget build(BuildContext context) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.85,
    minChildSize: 0.5,
    maxChildSize: 0.95,
    builder: (_, scroll) => Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: ListView(
        controller: scroll,
        padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 24.h),
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  asset.name,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.plannerEdit,
                onPressed: () => controller.edit(asset),
                icon: const Icon(
                  Icons.edit_outlined,
                  color: AppColors.textSecondary,
                ),
              ),
              Obx(
                () => IconButton(
                  tooltip: l10n.plannerDelete,
                  onPressed: controller.isDeleting.value
                      ? null
                      : () => controller.delete(asset),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.danger,
                  ),
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              TagChip(
                label: urgencyTagLabel(asset.urgency),
                color: AppColors.urgency(asset.urgency),
                icon: Icons.circle,
              ),
              TagChip(
                label: assetKindLabel(asset.isDispatch),
                color: AppColors.info,
              ),
              if (asset.category != null)
                TagChip(
                  label: asset.category!.name,
                  color: AppColors.textSecondary,
                ),
            ],
          ),
          if (asset.images.isNotEmpty) ...[
            SizedBox(height: 14.h),
            SizedBox(
              height: 110.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: asset.images.length,
                separatorBuilder: (_, _) => SizedBox(width: 8.w),
                itemBuilder: (_, index) => AppNetworkImage(
                  url: asset.images[index],
                  width: 150.w,
                  height: 110.h,
                  radius: 12.r,
                ),
              ),
            ),
          ],
          SizedBox(height: 14.h),
          Container(
            padding: EdgeInsets.all(14.w),
            decoration: plannerCardDecoration(),
            child: Column(
              children: [
                if (asset.targetInspectionDate != null)
                  _Row(
                    label: l10n.plannerTargetDate,
                    value: Formatters.date(asset.targetInspectionDate),
                  ),
                if (!asset.isDispatch && asset.month != null)
                  _Row(
                    label: l10n.plannerEveryYearOn,
                    value:
                        '${asset.day ?? 1} ${Formatters.monthName(asset.month!)}',
                  ),
                if (asset.address?.isNotEmpty ?? false)
                  _Row(label: l10n.plannerAddress, value: asset.address!),
                _Row(
                  label: l10n.plannerStatus,
                  value: assetStatusLabel(asset.status),
                ),
                if (asset.description?.isNotEmpty ?? false) ...[
                  const Divider(color: AppColors.divider),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      asset.description!,
                      style: TextStyle(fontSize: 13.sp, height: 1.4),
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            l10n.plannerOffers,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10.h),
          Obx(
            () => switch (controller.offersState.status.value) {
              ViewStatus.loading => AppShimmer(
                child: Column(
                  children: [
                    SkeletonBox(height: 160.h, radius: 14),
                    SizedBox(height: 10.h),
                    SkeletonBox(height: 160.h, radius: 14),
                  ],
                ),
              ),
              ViewStatus.empty => _Message(
                icon: Icons.inbox_outlined,
                text: l10n.plannerNoOffers,
              ),
              ViewStatus.error => Column(
                children: [
                  _Message(
                    icon: Icons.error_outline_rounded,
                    text: controller.offersState.errorMessage.value,
                  ),
                  TextButton(
                    onPressed: () => controller.loadOffers(asset.id),
                    child: Text(l10n.plannerRetry),
                  ),
                ],
              ),
              ViewStatus.success => Column(
                children: [
                  for (final offer in controller.offers)
                    Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: _OfferCard(offer: offer),
                    ),
                ],
              ),
            },
          ),
        ],
      ),
    ),
  );
}

class _OfferCard extends GetView<PlannerController> {
  const _OfferCard({required this.offer});

  final AssetOffer offer;

  @override
  Widget build(BuildContext context) {
    final quotation = offer.quotation;
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: plannerCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAvatar(
                url: offer.provider.avatar,
                name: offer.provider.name,
                size: 40.r,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.provider.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 14.sp,
                          color: AppColors.star,
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          Formatters.rating(offer.providerRating),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (offer.provider.profession != null)
                          Flexible(
                            child: Text(
                              ' · ${offer.provider.profession}',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                Formatters.euro(quotation.total),
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            quotation.title,
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600),
          ),
          if (quotation.description?.isNotEmpty ?? false) ...[
            SizedBox(height: 4.h),
            Text(
              quotation.description!,
              style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
            ),
          ],
          SizedBox(height: 8.h),
          _Row(
            label: l10n.plannerLabour(
              quotation.laborHours.toStringAsFixed(1),
              Formatters.hourly(quotation.hourlyRate),
            ),
            value: Formatters.euro(quotation.laborTotal),
          ),
          if (quotation.partsPrice > 0)
            _Row(
              label: l10n.plannerParts,
              value: Formatters.euro(quotation.partsPrice),
            ),
          if (quotation.materialCost > 0)
            _Row(
              label: l10n.plannerMaterials,
              value: Formatters.euro(quotation.materialCost),
            ),
          _Row(
            label: l10n.plannerSubtotal,
            value: Formatters.euro(quotation.subtotal),
          ),
          _Row(
            label: l10n.plannerVat(quotation.vatRate.toStringAsFixed(0)),
            value: Formatters.euro(quotation.vatAmount),
          ),
          SizedBox(height: 12.h),
          if (quotation.isOpen)
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: l10n.plannerChat,
                    icon: Icons.chat_bubble_outline_rounded,
                    variant: AppButtonVariant.outline,
                    height: 44.h,
                    onPressed: () => controller.chat(offer),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  flex: 2,
                  child: Obx(
                    () => AppButton(
                      label: l10n.plannerAcceptPay,
                      height: 44.h,
                      isLoading:
                          controller.acceptingQuotationId.value == quotation.id,
                      onPressed: controller.acceptingQuotationId.value == null
                          ? () => controller.acceptAndPay(offer)
                          : null,
                    ),
                  ),
                ),
              ],
            )
          else
            Row(
              children: [
                TagChip(
                  label: quotationStatusLabel(quotation.status),
                  color: quotation.isAccepted
                      ? AppColors.success
                      : AppColors.textSecondary,
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => controller.chat(offer),
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                  label: Text(l10n.plannerChat),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 3.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
        ),
        SizedBox(width: 10.w),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(20.w),
    decoration: plannerCardDecoration(),
    child: Column(
      children: [
        Icon(icon, size: 32.sp, color: AppColors.textMuted),
        SizedBox(height: 8.h),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}
