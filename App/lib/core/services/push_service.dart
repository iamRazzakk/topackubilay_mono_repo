import 'package:get/get.dart';

/// Push notifications. Disabled for now (no Firebase config in the app yet):
/// in-app notifications arrive over the socket (`notification:new`).
class PushService extends GetxService {
  bool get isEnabled => false;

  Future<void> init() async {}

  /// Would register the FCM token with `POST /devices`.
  Future<void> registerDevice() async {}

  Future<void> unregisterDevice() async {}
}
