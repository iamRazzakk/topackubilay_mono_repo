import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../app/routes/auth_flow.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/repositories/auth_repository.dart';

class LoginController extends GetxController {
  LoginController(this._auth, this._session, this._storage);

  final AuthRepository _auth;
  final SessionService _session;
  final StorageService _storage;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final RxBool rememberMe = true.obs;
  final RxBool isLoading = false.obs;
  final RxMap<String, String> fieldErrors = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    final remembered = _storage.rememberedEmail;
    if (remembered != null) emailController.text = remembered;
  }

  Future<void> login() async {
    fieldErrors.clear();
    if (!(formKey.currentState?.validate() ?? false)) return;
    Helpers.hideKeyboard();
    isLoading.value = true;
    try {
      final email = emailController.text.trim();
      final session = await _auth.login(
        email: email,
        password: passwordController.text,
      );
      await _storage.saveRememberedEmail(rememberMe.value ? email : null);
      await _session.start(session);
      passwordController.clear();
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

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
