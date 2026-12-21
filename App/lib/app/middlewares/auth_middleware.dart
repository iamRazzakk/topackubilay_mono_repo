import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../core/services/session_service.dart';
import '../routes/app_routes.dart';

/// Signed-in routes: signed out → login; unapproved technician → pending approval.
class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final session = Get.find<SessionService>();
    final target = AuthMiddleware.target(
      route: route,
      isLoggedIn: session.isLoggedIn,
      isPendingTechnician: session.isPendingTechnician,
    );
    return target == null ? null : RouteSettings(name: target);
  }

  /// Where to send the user instead of [route], or null to let them through.
  static String? target({required String? route, required bool isLoggedIn, required bool isPendingTechnician}) {
    if (!isLoggedIn) return Routes.LOGIN;
    if (isPendingTechnician && route != Routes.PENDING_APPROVAL) return Routes.PENDING_APPROVAL;
    return null;
  }
}

/// Login / register: a signed-in user skips straight to their home.
class GuestMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final session = Get.find<SessionService>();
    final target = GuestMiddleware.target(isLoggedIn: session.isLoggedIn, isPendingTechnician: session.isPendingTechnician);
    return target == null ? null : RouteSettings(name: target);
  }

  static String? target({required bool isLoggedIn, required bool isPendingTechnician}) {
    if (!isLoggedIn) return null;
    return isPendingTechnician ? Routes.PENDING_APPROVAL : Routes.MAIN;
  }
}
