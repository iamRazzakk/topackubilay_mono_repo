import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/photo_picker.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/validators.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/upload_repository.dart';

/// Edit name, phone, address, bio and avatar. No route arguments.
class EditProfileController extends GetxController {
  final SessionService _session = Get.find<SessionService>();
  final ProfileRepository _profile = Get.find<ProfileRepository>();
  final UploadRepository _uploads = Get.find<UploadRepository>();
  final PhotoPicker _picker = Get.find<PhotoPicker>();

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final bioController = TextEditingController();

  final RxBool isSaving = false.obs;
  final RxBool isUploadingAvatar = false.obs;
  final RxMap<String, String> fieldErrors = <String, String>{}.obs;

  UserModel? get user => _session.currentUser.value;

  @override
  void onInit() {
    super.onInit();
    final current = user;
    nameController.text = current?.name ?? '';
    phoneController.text = current?.phone ?? '';
    addressController.text = current?.address ?? '';
    bioController.text = current?.bio ?? '';
  }

  String? validateFullName(String? value) => Validators.fullName(value);
  String? validatePhone(String? value) => Validators.phone(value);

  String? validateBio(String? value) =>
      (value ?? '').length > 500 ? l10n.profileMaxChars(500) : null;

  Future<void> changeAvatar({required bool fromCamera}) async {
    final file = await _picker.pick(fromCamera: fromCamera);
    if (file == null) return;
    isUploadingAvatar.value = true;
    try {
      final uploaded = await _uploads.upload(
        purpose: UploadPurpose.avatar,
        bytes: await file.readAsBytes(),
        fileName: file.name,
      );
      await _session.updateUser(await _profile.update(avatarKey: uploaded.key));
      Helpers.showSuccess(l10n.profilePhotoUpdated);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } catch (_) {
      Helpers.showError(l10n.profilePhotoUploadFailed);
    } finally {
      isUploadingAvatar.value = false;
    }
  }

  Future<void> save() async {
    Helpers.hideKeyboard();
    fieldErrors.clear();
    if (!formKey.currentState!.validate()) return;
    isSaving.value = true;
    try {
      final updated = await _profile.update(
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        bio: bioController.text.trim(),
      );
      await _session.updateUser(updated);
      Get.back();
      Helpers.showSuccess(l10n.profileUpdated);
    } on ApiException catch (error) {
      if (error.fieldErrors.isNotEmpty) {
        fieldErrors
          ..clear()
          ..addAll(error.fieldErrors);
      }
      Helpers.showApiError(error);
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    bioController.dispose();
    super.onClose();
  }
}
