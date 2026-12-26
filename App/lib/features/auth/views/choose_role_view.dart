import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../data/models/user_model.dart';
import '../controllers/register_controller.dart';
import 'widgets/auth_scaffold.dart';

class ChooseRoleView extends GetView<RegisterController> {
  const ChooseRoleView({super.key});

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: l10n.authChooseRoleTitle,
    subtitle: l10n.authChooseRoleSubtitle,
    showBack: true,
    children: [
      Obx(
        () => Row(
          children: [
            Expanded(
              child: _RoleCard(
                image: AppAssets.roleCustomer,
                title: l10n.authRoleCustomer,
                subtitle: l10n.authRoleCustomerSubtitle,
                selected: controller.role.value == UserRole.customer,
                onTap: () => controller.chooseRole(UserRole.customer),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _RoleCard(
                image: AppAssets.roleTechnician,
                title: l10n.authRoleTechnician,
                subtitle: l10n.authRoleTechnicianSubtitle,
                selected: controller.role.value == UserRole.technician,
                onTap: () => controller.chooseRole(UserRole.technician),
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 32.h),
      AppButton(label: l10n.commonContinue, onPressed: controller.continueWithRole),
    ],
  );
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String image;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16.r),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: selected ? AppColors.primarySoft : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.border,
          width: selected ? 1.6 : 1,
        ),
      ),
      child: Column(
        children: [
          SvgPicture.asset(image, height: 90.h),
          SizedBox(height: 14.h),
          Text(
            title,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
        ],
      ),
    ),
  );
}
