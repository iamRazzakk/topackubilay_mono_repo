import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/edit_profile_controller.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  void _pickSource(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
    ),
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(
                Icons.photo_camera_outlined,
                color: AppColors.primary,
              ),
              title: Text(l10n.profileTakePhoto),
              onTap: () {
                Navigator.of(sheet).pop();
                controller.changeAvatar(fromCamera: true);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.photo_library_outlined,
                color: AppColors.primary,
              ),
              title: Text(l10n.profileChooseFromGallery),
              onTap: () {
                Navigator.of(sheet).pop();
                controller.changeAvatar(fromCamera: false);
              },
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(l10n.profileMenuEditProfile)),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: controller.formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Obx(() {
            final errors = controller.fieldErrors;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: controller.isSaving.value
                        ? null
                        : () => _pickSource(context),
                    child: Stack(
                      children: [
                        // Picked photo is only a preview until Save.
                        if (controller.pendingAvatar.value case final bytes?)
                          ClipOval(
                            child: Image.memory(
                              bytes,
                              key: const ValueKey('pendingAvatar'),
                              width: 96.r,
                              height: 96.r,
                              fit: BoxFit.cover,
                            ),
                          )
                        else
                          AppAvatar(
                            url: controller.user?.avatar,
                            name: controller.user?.name ?? '',
                            size: 96.r,
                          ),
                        if (controller.isUploadingAvatar.value)
                          Positioned.fill(
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Colors.black38,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: SizedBox(
                                width: 24.r,
                                height: 24.r,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        PositionedDirectional(
                          end: 0,
                          bottom: 0,
                          child: Container(
                            padding: EdgeInsets.all(6.r),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Icon(
                              Icons.camera_alt_rounded,
                              size: 16.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                AppTextField(
                  controller: controller.nameController,
                  label: l10n.profileFullName,
                  hint: l10n.profileFullNameHint,
                  prefixIcon: Icons.person_outline_rounded,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: controller.validateFullName,
                  errorText: errors['name'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.phoneController,
                  label: l10n.profilePhone,
                  hint: '+32 470 12 34 56',
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: controller.validatePhone,
                  errorText: errors['phone'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.addressController,
                  label: l10n.profileAddress,
                  hint: l10n.profileAddressHint,
                  prefixIcon: Icons.location_on_outlined,
                  keyboardType: TextInputType.streetAddress,
                  textInputAction: TextInputAction.next,
                  errorText: errors['address'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.bioController,
                  label: l10n.profileBio,
                  hint: l10n.profileBioHint,
                  maxLines: 4,
                  minLines: 3,
                  maxLength: 500,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  validator: controller.validateBio,
                  errorText: errors['bio'],
                ),
                SizedBox(height: 24.h),
                AppButton(
                  label: l10n.profileSaveChanges,
                  isLoading: controller.isSaving.value,
                  onPressed: controller.save,
                ),
              ],
            );
          }),
        ),
      ),
    ),
  );
}
