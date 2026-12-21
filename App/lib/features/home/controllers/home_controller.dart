import 'dart:async';

import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/artisan_models.dart';
import '../../../data/models/service_category_model.dart';
import '../../../data/repositories/artisan_repository.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/repositories/notification_repository.dart';

/// Customer home tab + "All services" (CATEGORIES). No route arguments.
class HomeController extends GetxController {
  final SessionService _session = Get.find<SessionService>();
  final CatalogRepository _catalog = Get.find<CatalogRepository>();
  final ArtisanRepository _artisans = Get.find<ArtisanRepository>();
  final NotificationRepository _notifications =
      Get.find<NotificationRepository>();
  final SocketService _socket = Get.find<SocketService>();

  final ViewState state = ViewState();
  final RxList<ServiceCategoryModel> categories = <ServiceCategoryModel>[].obs;
  final RxList<ArtisanModel> recommended = <ArtisanModel>[].obs;
  final RxInt unreadNotifications = 0.obs;
  final RxString categoryQuery = ''.obs;

  StreamSubscription<Object?>? _notificationSub;

  String get firstName => _session.currentUser.value?.firstName ?? '';
  String? get avatar => _session.currentUser.value?.avatar;

  /// Active categories filtered by the search box (CATEGORIES screen).
  List<ServiceCategoryModel> get filteredCategories {
    final query = categoryQuery.value.trim().toLowerCase();
    final active = categories.where((category) => category.isActive);
    if (query.isEmpty) return active.toList();
    return active
        .where((category) => category.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    load();
    loadUnread();
    _notificationSub = _socket.onNotificationNew.listen(
      (_) => unreadNotifications.value++,
    );
  }

  @override
  void onClose() {
    _notificationSub?.cancel();
    super.onClose();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    final categoriesFuture = _catalog.categories();
    final artisansFuture = _artisans.list(limit: 5)..ignore();
    final allCategories = await categoriesFuture;
    final artisans = await artisansFuture;
    categories.assignAll(allCategories.where((category) => category.isActive));
    recommended.assignAll(artisans.items);
    if (refresh) loadUnread();
    return categories.isEmpty && recommended.isEmpty;
  }, silent: refresh);

  Future<void> loadUnread() async {
    try {
      unreadNotifications.value = (await _notifications.list()).unreadCount;
    } catch (_) {
      // The badge is optional; the bell still opens the list.
    }
  }

  Future<void> openNotifications() async {
    await Get.toNamed(Routes.NOTIFICATIONS);
    loadUnread();
  }

  void openDispatch() =>
      Get.toNamed(Routes.ASSET_FORM, arguments: {'kind': 'dispatch'});

  void openAllCategories() {
    categoryQuery.value = '';
    Get.toNamed(Routes.CATEGORIES);
  }

  void openCategory(ServiceCategoryModel category) => Get.toNamed(
    Routes.ARTISANS,
    arguments: {'categoryId': category.id, 'categoryName': category.name},
  );

  void openArtisans() => Get.toNamed(Routes.ARTISANS);

  void openArtisan(ArtisanModel artisan) => Get.toNamed(
    Routes.ARTISAN_DETAILS,
    arguments: {'type': artisan.type, 'id': artisan.id},
  );
}
