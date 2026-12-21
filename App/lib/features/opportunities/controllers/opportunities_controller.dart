import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/asset_model.dart';
import '../../../data/repositories/asset_repository.dart';

/// Technician home tab: open assets along the technician's route.
/// No route arguments.
class OpportunitiesController extends GetxController {
  final AssetRepository _assets = Get.find<AssetRepository>();
  final SessionService _session = Get.find<SessionService>();

  /// all / annual_recurring / dispatch
  final RxString kind = 'all'.obs;

  late final PagedList<OpportunityModel> list = PagedList(
    (page) => _assets.opportunities(page: page, kind: kind.value),
  );

  String get firstName => _session.currentUser.value?.firstName ?? '';

  @override
  void onInit() {
    super.onInit();
    list.refresh();
  }

  void setKind(String value) {
    if (kind.value == value) return;
    kind.value = value;
    list.refresh();
  }

  void openNotifications() => Get.toNamed(Routes.NOTIFICATIONS);

  void open(OpportunityModel o) => Get.toNamed(
    Routes.CUSTOMER_PROFILE,
    arguments: {
      'customerId': o.customer.id,
      'name': o.customer.name,
      'assetId': o.id,
      'conversationId': o.conversationId,
    },
  );
}
