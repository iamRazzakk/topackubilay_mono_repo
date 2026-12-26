import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_network_image.dart';
import '../controllers/profile_controller.dart';
import 'widgets/profile_widgets.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(l10n.profileTitle),
      automaticallyImplyLeading: false,
    ),
    body: RefreshIndicator(
      onRefresh: controller.refreshProfile,
      child: Obx(() {
        final user = controller.user;
        final session = controller.session;
        final isCustomer = session.isCustomer;
        final isTechnician = session.isTechnician;
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          children: [
            ProfileCard(
              child: Row(
                children: [
                  AppAvatar(
                    url: user?.avatar,
                    name: user?.name ?? '',
                    size: 64.r,
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          user?.email ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Wrap(
                          spacing: 8.w,
                          runSpacing: 6.h,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (user != null)
                              StatusChip(
                                label: user.role.label,
                                color: AppColors.primary,
                              ),
                            if (user != null && !session.isEmployee)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  StarRow(
                                    rating: user.rating.average,
                                    size: 14,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    '${Formatters.rating(user.rating.average)} (${user.rating.count})',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            ProfileCard(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Column(
                children: [
                  _MenuTile(
                    icon: Icons.person_outline_rounded,
                    label: l10n.profileMenuEditProfile,
                    route: Routes.EDIT_PROFILE,
                  ),
                  _MenuTile(
                    icon: Icons.lock_outline_rounded,
                    label: l10n.profileMenuPassword,
                    route: Routes.PASSWORD_MANAGE,
                  ),
                  if (isCustomer || isTechnician)
                    _MenuTile(
                      icon: Icons.star_outline_rounded,
                      label: l10n.profileMenuMyRating,
                      route: Routes.MY_RATING,
                    ),
                  if (isCustomer || isTechnician)
                    _MenuTile(
                      icon: Icons.workspace_premium_outlined,
                      label: l10n.profileMenuSubscription,
                      route: Routes.SUBSCRIPTION,
                    ),
                  if (isTechnician)
                    _MenuTile(
                      icon: Icons.account_balance_wallet_outlined,
                      label: l10n.profileMenuPayoutHistory,
                      route: Routes.EARNINGS,
                    ),
                  if (isCustomer)
                    _MenuTile(
                      icon: Icons.savings_outlined,
                      label: l10n.profileMenuRegionalSubsidy,
                      route: Routes.REGIONAL_SUBSIDY,
                    ),
                  _MenuTile(
                    icon: Icons.language_rounded,
                    label: l10n.languageMenu,
                    route: Routes.LANGUAGE,
                    arguments: const {'fromProfile': true},
                    trailingText:
                        AppLanguage.names[AppLanguage.current.languageCode],
                  ),
                  _MenuTile(
                    icon: Icons.support_agent_rounded,
                    label: l10n.profileMenuSupport,
                    onTap: controller.contactSupport,
                    subtitle: AppStrings.supportEmail,
                  ),
                  _MenuTile(
                    icon: Icons.privacy_tip_outlined,
                    label: l10n.profileMenuPrivacy,
                    route: Routes.PRIVACY_POLICIES,
                  ),
                  if (!session.isEmployee)
                    _MenuTile(
                      icon: Icons.delete_outline_rounded,
                      label: l10n.profileMenuDeleteAccount,
                      route: Routes.DELETE_ACCOUNT,
                      color: AppColors.danger,
                    ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            ProfileCard(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: ListTile(
                onTap: controller.isLoggingOut.value ? null : controller.logout,
                leading: Icon(
                  Icons.logout_rounded,
                  color: AppColors.danger,
                  size: 22.sp,
                ),
                title: Text(
                  l10n.profileLogOut,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.danger,
                  ),
                ),
                trailing: controller.isLoggingOut.value
                    ? SizedBox(
                        width: 18.r,
                        height: 18.r,
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      )
                    : null,
              ),
            ),
          ],
        );
      }),
    ),
  );
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    this.route,
    this.onTap,
    this.arguments,
    this.trailingText,
    this.subtitle,
    this.color,
  });

  final IconData icon;
  final String label;
  final String? route;

  /// Used instead of [route] for actions that don't open a screen.
  final VoidCallback? onTap;
  final Object? arguments;

  /// Small grey value shown before the chevron (e.g. the current language).
  final String? trailingText;

  /// Small grey line under the label (e.g. the support e-mail).
  final String? subtitle;
  final Color? color;

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap ?? () => Get.toNamed(route!, arguments: arguments),
    leading: Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: (color ?? AppColors.primary).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(icon, size: 20.sp, color: color ?? AppColors.primary),
    ),
    title: Text(
      label,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textPrimary,
      ),
    ),
    subtitle: subtitle == null
        ? null
        : Text(
            subtitle!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (trailingText != null)
          Text(
            trailingText!,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
        Icon(
          Icons.chevron_right_rounded,
          color: AppColors.textMuted,
          size: 22.sp,
        ),
      ],
    ),
  );
}
