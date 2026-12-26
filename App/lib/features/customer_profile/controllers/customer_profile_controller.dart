import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/review_models.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../data/repositories/review_repository.dart';

/// A customer's public profile, seen by a technician from an opportunity.
///
/// Arguments (Map):
/// - `customerId` String (required)
/// - `name` String? — shown until reviews load
/// - `assetId` String? — the opportunity, linked to a new conversation
/// - `conversationId` String? — open this conversation instead of starting one
class CustomerProfileController extends GetxController {
  final ReviewRepository _reviews = Get.find<ReviewRepository>();
  final ChatRepository _chat = Get.find<ChatRepository>();

  late final String customerId;
  late final String name;
  String? assetId;
  String? conversationId;

  final RxBool isStartingChat = false.obs;

  late final PagedList<ReviewModel> reviews = PagedList(
    (page) => _reviews.forTarget('customer', customerId, page: page),
  );

  /// Average over the loaded reviews.
  double get average {
    final items = reviews.items;
    if (items.isEmpty) return 0;
    return items.fold<int>(0, (sum, review) => sum + review.rating) /
        items.length;
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments is Map ? Get.arguments as Map : const {};
    customerId = (args['customerId'] ?? '').toString();
    name = (args['name'] as String?) ?? l10n.customerProfileFallbackName;
    assetId = args['assetId'] as String?;
    conversationId = args['conversationId'] as String?;
    reviews.refresh();
  }

  Future<void> chat() async {
    if (isStartingChat.value) return;
    final existing = conversationId;
    if (existing != null && existing.isNotEmpty) {
      Get.toNamed(
        Routes.CHAT_CONVERSATION,
        arguments: {'conversationId': existing, 'title': name},
      );
      return;
    }
    isStartingChat.value = true;
    try {
      final conversation = await _chat.start(
        customerId: customerId,
        assetId: assetId,
      );
      conversationId = conversation.id;
      Get.toNamed(
        Routes.CHAT_CONVERSATION,
        arguments: {
          'conversationId': conversation.id,
          'title': conversation.title.isEmpty ? name : conversation.title,
        },
      );
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isStartingChat.value = false;
    }
  }
}
