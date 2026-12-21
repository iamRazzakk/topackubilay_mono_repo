import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/routes/auth_flow.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/technician_repository.dart';
import '../../../data/repositories/upload_repository.dart';

/// Choose role + sign up (technicians add VAT and the CBE document).
class RegisterController extends GetxController {
  RegisterController(
    this._auth,
    this._session,
    this._storage,
    this._uploads,
    this._technicians,
  );

  final AuthRepository _auth;
  final SessionService _session;
  final StorageService _storage;
  final UploadRepository _uploads;
  final TechnicianRepository _technicians;

  final Rx<UserRole> role = UserRole.customer.obs;
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final vatController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  /// Picked CBE document (name + bytes).
  final RxnString cbeFileName = RxnString();
  List<int>? _cbeBytes;
  final RxBool cbeMissing = false.obs;
  final RxBool isLoading = false.obs;
  final RxMap<String, String> fieldErrors = <String, String>{}.obs;

  bool get isTechnician => role.value == UserRole.technician;

  void chooseRole(UserRole value) => role.value = value;

  void continueWithRole() => Get.toNamed(Routes.REGISTER);

  Future<void> pickCbe() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (files.isEmpty) return;
    final file = files.first;
    final List<int> bytes;
    try {
      bytes = await file.xFile.readAsBytes();
    } catch (_) {
      Helpers.showError('Could not read this file. Try another one.');
      return;
    }
    if (bytes.length > 10 * 1024 * 1024) {
      Helpers.showError('The file is too large (max 10 MB).');
      return;
    }
    _cbeBytes = bytes;
    cbeFileName.value = file.name;
    cbeMissing.value = false;
  }

  Future<void> register() async {
    fieldErrors.clear();
    final valid = formKey.currentState?.validate() ?? false;
    cbeMissing.value = isTechnician && _cbeBytes == null;
    if (!valid || cbeMissing.value) return;
    Helpers.hideKeyboard();
    isLoading.value = true;
    try {
      final session = await _auth.register(
        role: role.value,
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        language: _storage.languageCode,
        vatNumber: isTechnician ? vatController.text.trim() : null,
      );
      await _session.start(session);
      if (isTechnician) await _uploadCbe();
      AuthFlow.goHome(session.user);
    } on ApiException catch (error) {
      fieldErrors
        ..clear()
        ..addAll(error.fieldErrors);
      if (error.fieldErrors.isEmpty) Helpers.showApiError(error);
    } finally {
      isLoading.value = false;
    }
  }

  /// The account exists already; a failed upload can be redone from Manage → Verification.
  Future<void> _uploadCbe() async {
    final name = cbeFileName.value!;
    try {
      final uploaded = await _uploads.upload(
        purpose: UploadPurpose.cbeDocument,
        bytes: _cbeBytes!,
        fileName: name,
      );
      await _technicians.updateVerification(
        cbeDocumentKey: uploaded.key,
        cbeDocumentName: name,
      );
    } on ApiException catch (error) {
      Helpers.showError(
        'Account created, but the CBE document could not be uploaded: ${error.message}',
      );
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    vatController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
