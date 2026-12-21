import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../data/models/user_model.dart';
import '../constants/app_strings.dart';
import '../network/api_client.dart';
import '../utils/helpers.dart';
import 'socket_service.dart';
import 'storage_service.dart';

/// Who is signed in. The single source of truth for the current user and role.
class SessionService extends GetxService {
  SessionService(this._storage, this._api, this._socket);

  final StorageService _storage;
  final ApiClient _api;
  final SocketService _socket;

  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  UserRole? get role => currentUser.value?.role;
  bool get isLoggedIn => currentUser.value != null && _storage.hasToken;
  bool get isCustomer => currentUser.value?.isCustomer ?? false;
  bool get isTechnician => currentUser.value?.isTechnician ?? false;
  bool get isEmployee => currentUser.value?.isEmployee ?? false;
  bool get isPendingTechnician => currentUser.value?.isPendingTechnician ?? false;

  @override
  void onInit() {
    super.onInit();
    _api.onSessionRefreshed = (session) {
      currentUser.value = session.user;
      _storage.saveUser(session.user.toJson());
      _socket.connect(session.token);
    };
    _api.onSessionExpired = expire;
  }

  /// Restores the cached user at startup (the splash then refreshes it from /profile).
  void resume() {
    final json = _storage.user;
    if (json == null || !_storage.hasToken) return;
    currentUser.value = UserModel.fromJson(json);
    final token = _storage.accessToken;
    if (token != null) _socket.connect(token);
  }

  /// After login / register / change-password.
  Future<void> start(AuthSession session) async {
    await _storage.saveTokens(accessToken: session.token, refreshToken: session.refreshToken);
    await _storage.saveUser(session.user.toJson());
    currentUser.value = session.user;
    _socket.connect(session.token);
  }

  Future<void> updateUser(UserModel user) async {
    currentUser.value = user;
    await _storage.saveUser(user.toJson());
  }

  /// Local sign-out (the caller has already told the server, if it could).
  Future<void> clear() async {
    _socket.disconnect();
    currentUser.value = null;
    await _storage.clearSession();
  }

  /// The refresh token was refused: sign out and go to login once.
  Future<void> expire() async {
    if (currentUser.value == null && !_storage.hasToken) return;
    await clear();
    if (Get.currentRoute != Routes.LOGIN) {
      Get.offAllNamed(Routes.LOGIN);
      Helpers.showInfo(AppStrings.sessionExpired);
    }
  }
}
