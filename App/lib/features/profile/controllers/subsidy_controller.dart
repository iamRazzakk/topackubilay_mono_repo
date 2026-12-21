import 'package:get/get.dart';

import '../../../core/services/link_service.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/content_models.dart';
import '../../../data/repositories/catalog_repository.dart';

/// Regional subsidies (grants) filtered by region. No route arguments.
class SubsidyController extends GetxController {
  final CatalogRepository _catalog = Get.find<CatalogRepository>();
  final LinkService _links = Get.find<LinkService>();

  /// Filter chips: label → API region (null = all).
  static const Map<String, String?> regions = {
    'All': null,
    'Brussels': 'brussels',
    'Flanders': 'flanders',
    'Wallonia': 'wallonia',
  };

  final ViewState state = ViewState();
  final RxList<GrantModel> grants = <GrantModel>[].obs;
  final RxnString region = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
        grants.assignAll(await _catalog.grants(region: region.value));
        return grants.isEmpty;
      }, silent: refresh);

  void selectRegion(String? value) {
    if (region.value == value) return;
    region.value = value;
    load();
  }

  void learnMore(GrantModel grant) {
    final url = grant.learnMoreUrl;
    if (url != null && url.isNotEmpty) _links.openUrl(url);
  }
}
