import 'dart:async';

import 'package:get/get.dart';

import '../../../core/services/session_service.dart';
import '../models/nav_tab.dart';

/// Role shell: tabs for the current role, selected index, back → first tab.
class MainNavController extends GetxController {
  MainNavController(this._session);

  final SessionService _session;

  final RxList<NavTab> tabs = <NavTab>[].obs;
  final RxInt index = 0.obs;
  StreamSubscription<Object?>? _userSub;

  @override
  void onInit() {
    super.onInit();
    tabs.assignAll(NavTab.forRole(_session.role));
    final initial = Get.arguments is Map ? (Get.arguments as Map)['tab'] : null;
    if (initial is String) select(tabs.indexWhere((tab) => tab.id == initial));
    var role = _session.role;
    _userSub = _session.currentUser.listen((user) {
      if (user == null || user.role == role) return;
      role = user.role;
      tabs.assignAll(NavTab.forRole(role));
      index.value = 0;
    });
  }

  void select(int value) {
    if (value >= 0 && value < tabs.length) index.value = value;
  }

  /// Android back: go to the first tab before leaving the app.
  bool handleBack() {
    if (index.value == 0) return true;
    index.value = 0;
    return false;
  }

  @override
  void onClose() {
    _userSub?.cancel();
    super.onClose();
  }
}
