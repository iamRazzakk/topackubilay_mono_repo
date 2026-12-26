import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/chat/controllers/chat_controller.dart';
import 'package:topackubilay/features/chat/controllers/chat_list_controller.dart';
import 'package:topackubilay/features/chat/views/chat_conversation_view.dart';
import 'package:topackubilay/features/chat/views/chat_list_view.dart';
import 'package:topackubilay/features/chat/views/widgets/conversation_tile.dart';
import 'package:topackubilay/features/chat/views/widgets/message_bubble.dart';
import 'package:topackubilay/features/chat/views/widgets/quotation_card.dart';
import 'package:topackubilay/features/chat/views/widgets/quotation_sheet.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

class _MockPhotoPicker extends Mock implements PhotoPicker {}

const _cid = 'conv-1';
const _customerId = '6b1d088557e4163d36abd198';
const _technicianId = '6b1d088657e4163d36abd199';

ConversationModel longConversation({
  int unread = 1234,
  bool online = true,
  String? name,
}) => ConversationModel.fromJson({
  ...loadFixtureMap('conversation'),
  'id': _cid,
  'title': longText,
  'category': longWord,
  'unreadCount': unread,
  'lastMessageText': longText,
  'lastMessageAt': '2026-12-20T10:00:00.000Z',
  'counterpart': {
    'type': 'technician',
    'id': _technicianId,
    'name': name ?? longName,
    'isOnline': online,
  },
});

Map<String, dynamic> _quotation(String status, String id) => {
  ...(loadFixtureMap('message_with_quotation')['quotation'] as Map)
      .cast<String, dynamic>(),
  'id': id,
  'status': status,
  'title': longText,
  'description': longText,
  'laborHours': 12345.5,
  'hourlyRate': 99999.99,
  'partsPrice': 1234567.89,
  'materialCost': 7654321.12,
  'subtotal': 98765432.1,
  'vatAmount': 12345678.9,
  'vatRate': 21,
  'total': 111111111.11,
  'laborTotal': 1234567.89,
};

/// Every kind of message, both directions, with long content.
List<MessageModel> longMessages() {
  var n = 0;
  MessageModel message(
    String senderId, {
    String? text,
    Map<String, dynamic>? quotation,
    List<Map<String, dynamic>> attachments = const [],
    String? sender,
  }) => MessageModel.fromJson({
    'id': 'm${n++}',
    'conversationId': _cid,
    'sender': sender ?? (senderId == _customerId ? 'customer' : 'provider'),
    'senderId': senderId,
    'text': ?text,
    'quotation': ?quotation,
    'attachments': attachments,
    'isRead': n.isEven,
    'createdAt': '2026-12-20T10:00:00.000Z',
  });
  return [
    for (final sender in [_customerId, _technicianId]) ...[
      message(sender, text: longText),
      message(sender, text: longWord),
      message(
        sender,
        attachments: [
          {
            'key': 'k',
            'url': 'https://example.com/$longWord.pdf',
            'name': '$longWord.pdf',
            'contentType': 'application/pdf',
          },
          {
            'key': 'i',
            'url': 'https://example.com/a.jpg',
            'name': 'a.jpg',
            'contentType': 'image/jpeg',
          },
        ],
      ),
    ],
    for (final status in [
      'sent',
      'accepted',
      'declined',
      'withdrawn',
      'some_unknown_backend_status',
      longWord,
    ])
      message(
        _technicianId,
        text: longText,
        quotation: _quotation(status, 'q-$status'),
      ),
    message('system', sender: 'system', text: longText),
    message(
      'system',
      sender: 'system',
      text: longWord,
      quotation: _quotation('accepted', 'q-sys'),
    ),
  ].reversed.toList();
}

void main() {
  setUpAll(registerFallbacks);

  group('conversation list', () {
    late StreamController<JsonMap> messageNew;

    setUp(() {
      final chat = MockChatRepository();
      final socket = MockSocketService();
      messageNew = StreamController<JsonMap>.broadcast();
      when(() => socket.onMessageNew).thenAnswer((_) => messageNew.stream);
      when(() => chat.conversations(page: any(named: 'page'))).thenAnswer(
        (_) async => pageOf([
          longConversation(),
          longConversation(unread: 0, online: false, name: longWord),
          longConversation(unread: 5),
        ]),
      );
      Get.put<ChatRepository>(chat);
      Get.put<SocketService>(withLifecycle(socket));
      Get.put<SessionService>(
        withLifecycle(
          fakeSession(user: userFromSession('auth_session_customer')),
        ),
      );
      Get.put(ChatListController());
    });

    tearDown(() async {
      await messageNew.close();
      Get.reset();
    });

    overflowMatrix(
      'ConversationTile (long name, title, last message, 99+ badge)',
      (tester, size, locale) async {
        await pumpForOverflow(
          tester,
          Column(
            children: [
              ConversationTile(conversation: longConversation(), onTap: () {}),
              ConversationTile(
                conversation: longConversation(
                  unread: 0,
                  online: false,
                  name: longWord,
                ),
                onTap: () {},
              ),
            ],
          ),
          size: size,
          locale: locale,
          wrapInScaffold: true,
        );
        expectNoOverflow(tester);
      },
    );

    overflowMatrix('ChatListView', (tester, size, locale) async {
      await pumpForOverflow(
        tester,
        const ChatListView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      expect(find.byType(ConversationTile), findsWidgets);
    });
  });

  group('conversation', () {
    late List<StreamController<JsonMap>> streams;

    setUp(() {
      final chat = MockChatRepository();
      final socket = withLifecycle(MockSocketService());
      streams = List.generate(4, (_) => StreamController<JsonMap>.broadcast());
      when(() => socket.onMessageNew).thenAnswer((_) => streams[0].stream);
      when(() => socket.onMessageRead).thenAnswer((_) => streams[1].stream);
      when(
        () => socket.onQuotationUpdated,
      ).thenAnswer((_) => streams[2].stream);
      when(() => socket.onTyping).thenAnswer((_) => streams[3].stream);
      when(
        () => chat.conversation(_cid),
      ).thenAnswer((_) async => longConversation());
      when(
        () => chat.messages(_cid, before: any(named: 'before')),
      ).thenAnswer((_) async => CursorPage(items: longMessages()));
      when(() => chat.markRead(_cid)).thenAnswer((_) async {});
      Get.put<ChatRepository>(chat);
      Get.put<JobRepository>(MockJobRepository());
      Get.put<UploadRepository>(MockUploadRepository());
      Get.put<SocketService>(socket);
      Get.put<LinkService>(withLifecycle(MockLinkService()));
      Get.put<PhotoPicker>(_MockPhotoPicker());
      Get.put<JobCheckout>(MockJobCheckout());
      Get.routing.args = {'conversationId': _cid, 'title': longText};
    });

    tearDown(() async {
      Get.routing.args = null;
      Get.reset();
      for (final stream in streams) {
        await stream.close();
      }
    });

    for (final session in [
      'auth_session_customer',
      'auth_session_technician_pending',
    ]) {
      overflowMatrix(
        'ChatConversationView as ${session.split('_')[2]} (bubbles, quotation cards, actions)',
        (tester, size, locale) async {
          Get.put<SessionService>(
            withLifecycle(fakeSession(user: userFromSession(session))),
          );
          Get.put(ChatController());
          await pumpForOverflow(
            tester,
            const ChatConversationView(),
            size: size,
            locale: locale,
          );
          expectNoOverflow(tester, reason: 'newest messages');
          expect(find.byType(MessageBubble), findsWidgets);

          // Scroll through the whole (reversed) history, checking each screen.
          for (var i = 0; i < 12; i++) {
            await tester.drag(
              find.byType(ListView).first,
              const Offset(0, 400),
            );
            await tester.pump();
            expectNoOverflow(tester, reason: 'scrolled ${i + 1}');
          }
          expect(find.byType(QuotationCard), findsWidgets);
          Get.delete<ChatController>(force: true);
          await tester.pump();
        },
        withKeyboard: true,
      );
    }

    overflowMatrix('QuotationSheet (technician)', (tester, size, locale) async {
      Get.put<SessionService>(
        withLifecycle(
          fakeSession(user: userFromSession('auth_session_technician_pending')),
        ),
      );
      Get.put(ChatController());
      await pumpForOverflow(
        tester,
        const Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: QuotationSheet(),
          ),
        ),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      Get.delete<ChatController>(force: true);
      await tester.pump();
    }, withKeyboard: true);
  });
}
