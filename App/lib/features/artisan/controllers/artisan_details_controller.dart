import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/paged_list.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/artisan_models.dart';
import '../../../data/models/review_models.dart';
import '../../../data/repositories/artisan_repository.dart';
import '../../../data/repositories/review_repository.dart';
import 'chat_starter.dart';

/// Route ARTISAN_DETAILS.
/// Arguments: {'type': 'technician' | 'company', 'id': String}.
class ArtisanDetailsController extends GetxController {
  final ArtisanRepository _artisans = Get.find<ArtisanRepository>();
  final ReviewRepository _reviews = Get.find<ReviewRepository>();

  String type = 'technician';
  String id = '';

  final ViewState state = ViewState();
  final Rxn<ArtisanDetail> detail = Rxn<ArtisanDetail>();
  final RxBool isStartingChat = false.obs;

  late final PagedList<ReviewModel> reviews = PagedList(
    (page) => _reviews.forTarget(type, id, page: page),
  );
  late final PagedList<ArtisanProject> projects = PagedList(
    (page) => _artisans.projects(type, id, page: page),
  );

  bool get isCompany => type == 'company';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      type = args['type']?.toString() ?? 'technician';
      id = args['id']?.toString() ?? '';
    }
    if (id.isEmpty) {
      state.fail(l10n.artisanProfileUnavailable);
      return;
    }
    load();
  }

  Future<void> load({bool refresh = false}) {
    reviews.refresh(silent: refresh);
    projects.refresh(silent: refresh);
    return state.run(() async {
      detail.value = await _artisans.detail(type, id);
      return false;
    }, silent: refresh);
  }

  void openProject(ArtisanProject project) =>
      Get.toNamed(Routes.OLD_PROJECT_DETAILS, arguments: {'project': project});

  Future<void> startChat() async {
    if (isStartingChat.value || id.isEmpty) return;
    isStartingChat.value = true;
    await startArtisanChat(type: type, id: id);
    isStartingChat.value = false;
  }
}
