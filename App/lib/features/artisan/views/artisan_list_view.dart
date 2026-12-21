import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/artisan_models.dart';
import '../controllers/artisan_list_controller.dart';
import 'widgets/artisan_widgets.dart';

/// Technicians and companies, optionally filtered by service category.
class ArtisanListView extends GetView<ArtisanListController> {
  const ArtisanListView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: Text(controller.title)),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 4.h),
              child: Obx(() {
                final selected = controller.type.value;
                return Row(
                  children: [
                    _FilterChip(label: 'All', selected: selected == null, onTap: () => controller.setType(null)),
                    SizedBox(width: 8.w),
                    _FilterChip(
                      label: 'Technicians',
                      selected: selected == 'technician',
                      onTap: () => controller.setType('technician'),
                    ),
                    SizedBox(width: 8.w),
                    _FilterChip(
                      label: 'Companies',
                      selected: selected == 'company',
                      onTap: () => controller.setType('company'),
                    ),
                  ],
                );
              }),
            ),
            Expanded(
              child: PagedListView<ArtisanModel>(
                list: controller.list,
                empty: const EmptyState(
                  title: 'No artisans found',
                  message: 'No technicians or companies are available here yet.',
                ),
                itemBuilder: (_, artisan, _) => Obx(
                  () => ArtisanCard(
                    artisan: artisan,
                    onTap: () => controller.openArtisan(artisan),
                    onChat: () => controller.chat(artisan),
                    isChatLoading: controller.chattingId.value == artisan.id,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        selectedColor: AppColors.primary,
        backgroundColor: AppColors.surface,
        side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
        labelStyle: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AppColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      );
}
