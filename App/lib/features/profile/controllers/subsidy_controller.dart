import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/services/link_service.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/content_models.dart';
import '../../../data/repositories/catalog_repository.dart';

/// Regional subsidies (grants) filtered by region. No route arguments.
class SubsidyController extends GetxController {
  final CatalogRepository _catalog = Get.find<CatalogRepository>();
  final LinkService _links = Get.find<LinkService>();

  /// Filter chips: English name → API region (null = all). The chip text
  /// comes from [regionLabel].
  static const Map<String, String?> regions = {
    'All': null,
    'Brussels': 'brussels',
    'Flanders': 'flanders',
    'Wallonia': 'wallonia',
  };

  /// Translated chip label for an API region (null = all).
  static String regionLabel(String? region) => switch (region) {
    'brussels' => l10n.profileRegionBrussels,
    'flanders' => l10n.profileRegionFlanders,
    'wallonia' => l10n.profileRegionWallonia,
    _ => l10n.profileRegionAll,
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
