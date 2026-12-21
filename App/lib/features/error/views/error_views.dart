import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/services/session_service.dart';
import '../../../core/widgets/app_button.dart';

class _ErrorPage extends StatelessWidget {
  const _ErrorPage({
    required this.image,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String image;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            const Spacer(),
            SvgPicture.asset(image, height: 200.h),
            SizedBox(height: 28.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 8.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
            ),
            const Spacer(),
            AppButton(label: actionLabel, onPressed: onAction),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    ),
  );
}

void _goHome() {
  final session = Get.isRegistered<SessionService>()
      ? Get.find<SessionService>()
      : null;
  Get.offAllNamed(session?.isLoggedIn ?? false ? Routes.MAIN : Routes.LOGIN);
}

class NoInternetView extends StatelessWidget {
  const NoInternetView({super.key});

  @override
  Widget build(BuildContext context) => _ErrorPage(
    image: AppAssets.noInternet,
    title: 'No Internet Connection',
    message: AppStrings.noInternet,
    actionLabel: AppStrings.retry,
    onAction: () => Get.offAllNamed(Routes.SPLASH),
  );
}

class NoDataView extends StatelessWidget {
  const NoDataView({super.key});

  @override
  Widget build(BuildContext context) => const _ErrorPage(
    image: AppAssets.noData,
    title: 'Oops!',
    message: 'No data found here yet.',
    actionLabel: AppStrings.goHome,
    onAction: _goHome,
  );
}

class NotFoundView extends StatelessWidget {
  const NotFoundView({super.key});

  @override
  Widget build(BuildContext context) => const _ErrorPage(
    image: AppAssets.notFound,
    title: "We're Unable to Find This Page",
    message: 'The page you are looking for was moved or no longer exists.',
    actionLabel: AppStrings.goHome,
    onAction: _goHome,
  );
}
