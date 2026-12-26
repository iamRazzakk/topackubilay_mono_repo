import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../data/models/chat_models.dart';
import '../../../../data/models/quotation_model.dart';
import '../../controllers/chat_controller.dart';
import '../../../../core/l10n/l10n.dart';

/// Devis card shown inside a message.
class QuotationCard extends GetView<ChatController> {
  const QuotationCard({super.key, required this.message});

  final MessageModel message;

  static String _number(double value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(2);

  static Color statusColor(String status) => switch (status) {
    'accepted' => AppColors.success,
    'declined' => AppColors.danger,
    'withdrawn' => AppColors.textMuted,
    _ => AppColors.warning,
  };

  static String statusLabel(String status) => switch (status) {
    'sent' => l10n.chatStatusSent,
    'accepted' => l10n.chatStatusAccepted,
    'declined' => l10n.chatStatusDeclined,
    'withdrawn' => l10n.chatStatusWithdrawn,
    _ => status,
  };

  @override
  Widget build(BuildContext context) {
    final QuotationModel quotation = message.quotation!;
    final color = statusColor(quotation.status);
    final laborTotal = quotation.laborTotal > 0
        ? quotation.laborTotal
        : quotation.laborHours * quotation.hourlyRate;

    return Container(
      width: 290.w,
      margin: EdgeInsets.only(bottom: 4.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.r),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.request_quote_outlined,
                  size: 18.sp,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  quotation.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: 6.w),
              // Capped so an unexpected long status can't push the title out.
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 110.w),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    statusLabel(quotation.status),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if ((quotation.description ?? '').isNotEmpty) ...[
            SizedBox(height: 8.h),
            Text(
              quotation.description!,
              style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
            ),
          ],
          SizedBox(height: 10.h),
          _row(
            l10n.chatLabourLine(
              _number(quotation.laborHours),
              Formatters.hourly(quotation.hourlyRate),
            ),
            Formatters.euro(laborTotal),
          ),
          if (quotation.partsPrice > 0)
            _row(l10n.chatParts, Formatters.euro(quotation.partsPrice)),
          if (quotation.materialCost > 0)
            _row(l10n.chatMaterial, Formatters.euro(quotation.materialCost)),
          if (quotation.subtotal > 0)
            _row(l10n.chatSubtotal, Formatters.euro(quotation.subtotal)),
          _row(
            l10n.chatVatRate(_number(quotation.vatRate)),
            Formatters.euro(quotation.vatAmount),
          ),
          Divider(height: 16.h, color: AppColors.divider),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.chatTotal,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                Formatters.euro(quotation.total),
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          Obx(() {
            final busy = controller.busyQuotationId.value == quotation.id;
            final anyBusy = controller.busyQuotationId.value != null;
            if (controller.canDecide(message)) {
              return Padding(
                padding: EdgeInsets.only(top: 12.h),
                child: Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: l10n.chatDecline,
                        variant: AppButtonVariant.outline,
                        height: 42.h,
                        onPressed: anyBusy
                            ? null
                            : () => controller.decline(quotation),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      flex: 2,
                      child: AppButton(
                        label: l10n.chatAcceptAndPay,
                        height: 42.h,
                        isLoading: busy,
                        onPressed: anyBusy
                            ? null
                            : () => controller.acceptAndPay(quotation),
                      ),
                    ),
                  ],
                ),
              );
            }
            if (controller.canWithdraw(message)) {
              return Padding(
                padding: EdgeInsets.only(top: 12.h),
                child: AppButton(
                  label: l10n.chatWithdraw,
                  variant: AppButtonVariant.outline,
                  height: 42.h,
                  isLoading: busy,
                  onPressed: anyBusy
                      ? null
                      : () => controller.withdraw(quotation),
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: EdgeInsets.symmetric(vertical: 2.h),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
        ),
        Text(
          value,
          style: TextStyle(fontSize: 13.sp, color: AppColors.textPrimary),
        ),
      ],
    ),
  );
}
