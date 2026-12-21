import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/state_view.dart';
import '../controllers/home_controller.dart';
import 'widgets/category_tile.dart';

/// "Here is all services": searchable grid of every service category.
class CategoriesView extends GetView<HomeController> {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('All services')),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 8.h),
              child: TextField(
                onChanged: (value) => controller.categoryQuery.value = value,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search services',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => controller.load(refresh: true),
                child: StateView(
                  state: controller.state,
                  onRetry: controller.load,
                  skeleton: const _GridSkeleton(),
                  empty: const EmptyState(title: 'No services yet'),
                  builder: (_) => Obx(() {
                    final categories = controller.filteredCategories;
                    if (categories.isEmpty) {
                      return const EmptyState(title: 'No matching services', message: 'Try another search term.');
                    }
                    return GridView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                      itemCount: categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.h,
                        mainAxisExtent: 130.h,
                      ),
                      itemBuilder: (_, index) => CategoryTile(
                        category: categories[index],
                        onTap: () => controller.openCategory(categories[index]),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      );
}

class _GridSkeleton extends StatelessWidget {
  const _GridSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          itemCount: 8,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            mainAxisExtent: 130.h,
          ),
          itemBuilder: (_, _) => SkeletonBox(height: 130.h, radius: 14),
        ),
      );
}
