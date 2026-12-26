import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/artisan_models.dart';
import '../../../data/repositories/artisan_repository.dart';
import 'chat_starter.dart';

/// Route ARTISANS.
/// Arguments (all optional): {'categoryId': String, 'categoryName': String}.
class ArtisanListController extends GetxController {
  final ArtisanRepository _artisans = Get.find<ArtisanRepository>();

  String? categoryId;
  String? categoryName;

  /// null = all, 'technician' or 'company'.
  final RxnString type = RxnString();

  /// Artisan id whose chat is being opened.
  final RxnString chattingId = RxnString();

  late final PagedList<ArtisanModel> list = PagedList(
    (page) =>
        _artisans.list(page: page, categoryId: categoryId, type: type.value),
  );

  String get title => (categoryName == null || categoryName!.isEmpty)
      ? l10n.artisanTitle
      : categoryName!;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      categoryId = args['categoryId']?.toString();
      categoryName = args['categoryName']?.toString();
    }
    list.refresh();
  }

  void setType(String? value) {
    if (type.value == value) return;
    type.value = value;
    list.refresh();
  }

  void openArtisan(ArtisanModel artisan) => Get.toNamed(
    Routes.ARTISAN_DETAILS,
    arguments: {'type': artisan.type, 'id': artisan.id},
  );

  Future<void> chat(ArtisanModel artisan) async {
    if (chattingId.value != null) return;
    chattingId.value = artisan.id;
    await startArtisanChat(type: artisan.type, id: artisan.id);
    chattingId.value = null;
  }
}
