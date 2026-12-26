import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../controllers/chat_controller.dart';
import '../../../../core/l10n/l10n.dart';

/// Bottom sheet form for a technician to send a Devis.
class QuotationSheet extends GetView<ChatController> {
  const QuotationSheet({super.key});

  static const _number = TextInputType.numberWithOptions(decimal: true);

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * 0.9,
    ),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    // No keyboard padding here: Get.bottomSheet already lifts the sheet
    // above the keyboard (adding it again left a blank gap).
    child: SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
        child: Form(
          key: controller.quoteFormKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              Text(
                l10n.chatSendQuotation,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: controller.quoteTitle,
                label: l10n.chatQuoteTitleLabel,
                hint: l10n.chatQuoteTitleHint,
                validator: controller.validateTitle,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
              ),
              SizedBox(height: 12.h),
              AppTextField(
                controller: controller.quoteDescription,
                label: l10n.chatQuoteDescriptionLabel,
                hint: l10n.chatQuoteDescriptionHint,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              SizedBox(height: 12.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: controller.quoteHours,
                      label: l10n.chatQuoteHoursLabel,
                      hint: '2',
                      keyboardType: _number,
                      validator: controller.validateHours,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: AppTextField(
                      controller: controller.quoteRate,
                      label: l10n.chatQuoteRateLabel,
                      hint: '65',
                      keyboardType: _number,
                      validator: controller.validateRate,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: controller.quoteParts,
                      label: l10n.chatQuotePartsLabel,
                      hint: '0',
                      keyboardType: _number,
                      validator: controller.validateOptionalAmount,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: AppTextField(
                      controller: controller.quoteMaterial,
                      label: l10n.chatQuoteMaterialLabel,
                      hint: '0',
                      keyboardType: _number,
                      validator: controller.validateOptionalAmount,
                      textInputAction: TextInputAction.done,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Text(
                l10n.chatVat,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 6.h),
              Obx(
                () => Row(
                  children: [
                    for (final rate in const [6, 21]) ...[
                      ChoiceChip(
                        label: Text(l10n.chatPercent(rate)),
                        selected: controller.quoteVat.value == rate,
                        onSelected: (_) => controller.setVat(rate),
                        selectedColor: AppColors.primarySoft,
                        labelStyle: TextStyle(
                          color: controller.quoteVat.value == rate
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8.w),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 14.h),
              Obx(() {
                final draft = controller.quoteDraft.value;
                return Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      _line(l10n.chatLabour, Formatters.euro(draft.laborTotal)),
                      _line(l10n.chatSubtotal, Formatters.euro(draft.subtotal)),
                      _line(
                        l10n.chatVatRate('${draft.vatRate}'),
                        Formatters.euro(draft.vatAmount),
                      ),
                      Divider(height: 14.h, color: AppColors.divider),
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
                            Formatters.euro(draft.total),
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        l10n.chatQuoteFinalTotalNote,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              SizedBox(height: 16.h),
              Obx(
                () => AppButton(
                  label: l10n.chatSendQuotation,
                  icon: Icons.send_rounded,
                  isLoading: controller.isSendingQuote.value,
                  onPressed: controller.submitQuotation,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _line(String label, String value) => Padding(
    padding: EdgeInsets.symmetric(vertical: 2.h),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
        ),
        Text(value, style: TextStyle(fontSize: 13.sp)),
      ],
    ),
  );
}
