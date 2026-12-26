import 'package:flutter/foundation.dart';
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

  /// The photo picked but not saved yet: shown as a preview, uploaded on Save.
  final Rxn<Uint8List> pendingAvatar = Rxn<Uint8List>();
  String _pendingAvatarName = 'avatar.jpg';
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

  /// Picks a photo and only previews it; nothing is uploaded until [save].
  Future<void> changeAvatar({required bool fromCamera}) async {
    final file = await _picker.pick(fromCamera: fromCamera);
    if (file == null) return;
    try {
      pendingAvatar.value = await file.readAsBytes();
      _pendingAvatarName = file.name;
    } catch (_) {
      Helpers.showError(l10n.profilePhotoUploadFailed);
    }
  }

  /// Uploads the pending photo; returns its key, or null after showing why it failed.
  Future<String?> _uploadPendingAvatar(Uint8List bytes) async {
    isUploadingAvatar.value = true;
    try {
      final uploaded = await _uploads.upload(
        purpose: UploadPurpose.avatar,
        bytes: bytes,
        fileName: _pendingAvatarName,
      );
      return uploaded.key;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } catch (_) {
      Helpers.showError(l10n.profilePhotoUploadFailed);
    } finally {
      isUploadingAvatar.value = false;
    }
    return null;
  }

  Future<void> save() async {
    Helpers.hideKeyboard();
    fieldErrors.clear();
    if (!formKey.currentState!.validate()) return;
    isSaving.value = true;
    try {
      String? avatarKey;
      final photo = pendingAvatar.value;
      if (photo != null) {
        avatarKey = await _uploadPendingAvatar(photo);
        if (avatarKey == null) return; // upload failed: keep the preview, stay
      }
      final updated = await _profile.update(
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        bio: bioController.text.trim(),
        avatarKey: avatarKey,
      );
      pendingAvatar.value = null;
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
