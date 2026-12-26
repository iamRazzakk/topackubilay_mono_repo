import 'dart:async';

import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/network/api_response.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/chat_models.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../core/l10n/l10n.dart';

/// Messages tab (every role). No route arguments.
class ChatListController extends GetxController {
  final ChatRepository _chat = Get.find<ChatRepository>();
  final SocketService _socket = Get.find<SocketService>();
  final SessionService _session = Get.find<SessionService>();

  late final PagedList<ConversationModel> conversations = PagedList(
    (page) => _chat.conversations(page: page),
  );

  StreamSubscription<JsonMap>? _messageSub;
  Worker? _itemsWorker;
  final Set<String> _joined = {};
  String? _openConversationId;

  String? get _myId => _session.currentUser.value?.id;

  @override
  void onInit() {
    super.onInit();
    // `message:new` is only sent to conversation rooms, so the list joins every loaded conversation.
    _itemsWorker = ever<List<ConversationModel>>(
      conversations.items,
      (_) => _joinLoaded(),
    );
    _messageSub = _socket.onMessageNew.listen(_onMessageNew);
    conversations.refresh();
  }

  Future<void> refreshList() => conversations.refresh(silent: true);

  void _joinLoaded() {
    for (final conversation in conversations.items) {
      if (_joined.add(conversation.id)) {
        _socket.joinConversation(conversation.id);
      }
    }
  }

  void _onMessageNew(JsonMap payload) {
    final messageJson = asMapOrNull(payload['message']);
    if (messageJson == null) return;
    final message = MessageModel.fromJson(messageJson);
    final conversationId = asString(
      payload['conversationId'],
      message.conversationId,
    );
    final items = conversations.items;
    final index = items.indexWhere(
      (conversation) => conversation.id == conversationId,
    );
    if (index == -1) {
      conversations.refresh(silent: true);
      return;
    }
    final current = items[index];
    final countsAsUnread =
        message.senderId != _myId && _openConversationId != conversationId;
    final updated = current.copyWith(
      lastMessageText: previewOf(message),
      lastMessageAt: message.createdAt ?? DateTime.now(),
      unreadCount: countsAsUnread
          ? current.unreadCount + 1
          : current.unreadCount,
    );
    items
      ..removeAt(index)
      ..insert(0, updated);
  }

  static String previewOf(MessageModel message) {
    final text = message.text?.trim() ?? '';
    if (text.isNotEmpty) return text;
    if (message.quotation != null) {
      return l10n.chatPreviewQuotation(message.quotation!.title);
    }
    if (message.attachments.isNotEmpty) {
      return message.attachments.first.isImage
          ? l10n.chatPhoto
          : l10n.chatAttachment;
    }
    return '';
  }

  void _clearUnread(String conversationId) {
    final index = conversations.items.indexWhere(
      (conversation) => conversation.id == conversationId,
    );
    if (index == -1 || conversations.items[index].unreadCount == 0) return;
    conversations.items[index] = conversations.items[index].copyWith(
      unreadCount: 0,
    );
  }

  Future<void> open(ConversationModel conversation) async {
    _openConversationId = conversation.id;
    _clearUnread(conversation.id);
    await Get.toNamed(
      Routes.CHAT_CONVERSATION,
      arguments: {
        'conversationId': conversation.id,
        'title': conversation.counterpart.name,
      },
    );
    _openConversationId = null;
    _clearUnread(conversation.id);
    // The conversation screen leaves the room on close; keep listening for the list.
    _socket.joinConversation(conversation.id);
  }

  @override
  void onClose() {
    _messageSub?.cancel();
    _itemsWorker?.dispose();
    for (final id in _joined) {
      _socket.leaveConversation(id);
    }
    super.onClose();
  }
}
