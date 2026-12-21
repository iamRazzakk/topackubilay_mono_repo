import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/models/common_models.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/features/chat/controllers/chat_list_controller.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

const _conversationId = '6b1d088757e4163d36abd1a4';
const _customerId = '6b1d088557e4163d36abd198';
const _technicianId = '6b1d088657e4163d36abd199';

Map<String, dynamic> _messagePayload({
  String id = 'm-new',
  String conversationId = _conversationId,
  String senderId = _technicianId,
  String? text = 'New message',
  Map<String, dynamic>? quotation,
  List<Map<String, dynamic>> attachments = const [],
}) =>
    {
      'conversationId': conversationId,
      'message': {
        'id': id,
        'conversationId': conversationId,
        'sender': senderId == _customerId ? 'customer' : 'provider',
        'senderId': senderId,
        'text': ?text,
        'quotation': ?quotation,
        'attachments': attachments,
        'createdAt': '2026-12-20T10:00:00.000Z',
      },
    };

/// Lets GetX start a mocked [GetxService].
T _service<T extends GetLifeCycleBase>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  return mock;
}

ConversationModel _conversation(String id, {int unread = 0}) => ConversationModel(
      id: id,
      title: 'Conv $id',
      counterpart: PartyRef(id: 'p-$id', name: 'Person $id'),
      unreadCount: unread,
    );

void main() {
  late MockChatRepository chat;
  late MockSocketService socket;
  late StreamController<JsonMap> messageNew;

  Paginated<ConversationModel> fixturePage() => pageFixture('conversations_page_customer', ConversationModel.fromJson);

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    chat = MockChatRepository();
    socket = MockSocketService();
    messageNew = StreamController<JsonMap>.broadcast();
    when(() => socket.onMessageNew).thenAnswer((_) => messageNew.stream);
    when(() => chat.conversations(page: any(named: 'page'))).thenAnswer((_) async => fixturePage());
    Get.put<ChatRepository>(chat);
    Get.put<SocketService>(_service(socket));
    Get.put<SessionService>(_service(fakeSession(user: userFromSession('auth_session_customer'))));
  });

  tearDown(() async {
    await messageNew.close();
    Get.reset();
  });

  Future<ChatListController> create() async {
    final controller = Get.put(ChatListController());
    await pumpEventQueue();
    return controller;
  }

  group('load', () {
    test('loads conversations from the repository', () async {
      final controller = await create();

      expect(controller.conversations.state.status.value, ViewStatus.success);
      expect(controller.conversations.items, hasLength(1));
      final first = controller.conversations.items.first;
      expect(first.id, _conversationId);
      expect(first.unreadCount, 2);
      expect(first.counterpart.name, 'Tom Technician');
      verify(() => chat.conversations(page: 1)).called(1);
    });

    test('empty list → empty state', () async {
      when(() => chat.conversations(page: any(named: 'page'))).thenAnswer((_) async => pageOf(<ConversationModel>[]));

      final controller = await create();

      expect(controller.conversations.state.status.value, ViewStatus.empty);
    });

    test('ApiException → error state with the message', () async {
      when(() => chat.conversations(page: any(named: 'page'))).thenThrow(const ApiException('Server down', statusCode: 500));

      final controller = await create();

      expect(controller.conversations.state.status.value, ViewStatus.error);
      expect(controller.conversations.state.errorMessage.value, 'Server down');
    });

    test('joins the room of every loaded conversation, once', () async {
      final controller = await create();
      verify(() => socket.joinConversation(_conversationId)).called(1);

      when(() => chat.conversations(page: any(named: 'page')))
          .thenAnswer((_) async => pageOf([_conversation(_conversationId), _conversation('c2')]));
      await controller.refreshList();
      await pumpEventQueue();

      verify(() => socket.joinConversation('c2')).called(1);
      verifyNever(() => socket.joinConversation(_conversationId));
    });

    test('onClose leaves every joined room', () async {
      await create();
      Get.delete<ChatListController>();

      verify(() => socket.leaveConversation(_conversationId)).called(1);
    });
  });

  group('socket message:new', () {
    test('moves the conversation to the top, updates preview and bumps unread', () async {
      when(() => chat.conversations(page: any(named: 'page')))
          .thenAnswer((_) async => pageOf([_conversation('c0'), _conversation(_conversationId, unread: 2)]));
      final controller = await create();

      messageNew.add(_messagePayload(text: 'Are you available tomorrow?'));
      await pumpEventQueue();

      final top = controller.conversations.items.first;
      expect(top.id, _conversationId);
      expect(top.unreadCount, 3);
      expect(top.lastMessageText, 'Are you available tomorrow?');
      expect(top.lastMessageAt!.isAtSameMomentAs(DateTime.parse('2026-12-20T10:00:00.000Z')), isTrue);
      expect(controller.conversations.items[1].id, 'c0');
    });

    test('my own message does not bump unread', () async {
      final controller = await create();

      messageNew.add(_messagePayload(senderId: _customerId, text: 'Mine'));
      await pumpEventQueue();

      expect(controller.conversations.items.first.unreadCount, 2);
      expect(controller.conversations.items.first.lastMessageText, 'Mine');
    });

    test('unknown conversation → silent refresh', () async {
      await create();
      clearInteractions(chat);

      messageNew.add(_messagePayload(conversationId: 'unknown'));
      await pumpEventQueue();

      verify(() => chat.conversations(page: 1)).called(1);
    });

    test('payload without a message is ignored', () async {
      final controller = await create();
      clearInteractions(chat);

      messageNew.add({'conversationId': _conversationId});
      await pumpEventQueue();

      verifyNever(() => chat.conversations(page: any(named: 'page')));
      expect(controller.conversations.items.first.unreadCount, 2);
    });
  });

  group('previewOf', () {
    MessageModel message(Map<String, dynamic> payload) => MessageModel.fromJson(payload['message'] as Map<String, dynamic>);

    test('text, quotation, photo, attachment, nothing', () {
      expect(ChatListController.previewOf(message(_messagePayload(text: '  hi  '))), 'hi');
      expect(
        ChatListController.previewOf(message(_messagePayload(text: null, quotation: {'id': 'q', 'title': 'Roof fix'}))),
        'Quotation: Roof fix',
      );
      expect(
        ChatListController.previewOf(message(_messagePayload(text: null, attachments: [
          {'key': 'k', 'contentType': 'image/png'},
        ]))),
        'Photo',
      );
      expect(
        ChatListController.previewOf(message(_messagePayload(text: null, attachments: [
          {'key': 'k', 'contentType': 'application/pdf'},
        ]))),
        'Attachment',
      );
      expect(ChatListController.previewOf(message(_messagePayload(text: null))), '');
    });
  });

  group('open', () {
    testWidgets('clears unread, navigates with args, ignores unread while open and rejoins on return', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = Get.put(ChatListController());
      await tester.pump();
      final conversation = controller.conversations.items.first;
      expect(conversation.unreadCount, 2);
      clearInteractions(socket);

      var done = false;
      unawaited(controller.open(conversation).then((_) => done = true));
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': _conversationId, 'title': 'Tom Technician'});
      expect(controller.conversations.items.first.unreadCount, 0);

      // A message in the open conversation is not unread.
      messageNew.add(_messagePayload(text: 'While open'));
      await tester.pump();
      expect(controller.conversations.items.first.unreadCount, 0);
      expect(controller.conversations.items.first.lastMessageText, 'While open');

      Get.back<void>();
      await pumpTransitions(tester);

      expect(done, isTrue);
      expect(Get.currentRoute, Routes.MAIN);
      verify(() => socket.joinConversation(_conversationId)).called(1);

      // After returning, new messages count again.
      messageNew.add(_messagePayload(id: 'm-2', text: 'After'));
      await tester.pump();
      expect(controller.conversations.items.first.unreadCount, 1);
    });
  });
}
