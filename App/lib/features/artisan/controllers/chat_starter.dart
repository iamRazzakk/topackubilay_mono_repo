import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/repositories/chat_repository.dart';

/// Opens (or reuses) a conversation with a technician/company and navigates to it.
/// Returns false when the request failed (error already shown).
Future<bool> startArtisanChat({
  required String type,
  required String id,
}) async {
  try {
    final conversation = await Get.find<ChatRepository>().start(
      providerType: type,
      providerId: id,
    );
    Get.toNamed(
      Routes.CHAT_CONVERSATION,
      arguments: {
        'conversationId': conversation.id,
        'title': conversation.counterpart.name,
      },
    );
    return true;
  } catch (error) {
    Helpers.showApiError(error);
    return false;
  }
}
