import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/models/quotation_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('ConversationModel', () {
    test('conversation fixture', () {
      final conversation = ConversationModel.fromJson(loadFixtureMap('conversation'));
      expect(conversation.id, '6b1d088757e4163d36abd1a4');
      expect(conversation.title, 'Water tank');
      expect(conversation.category, 'Certified plumbers');
      expect(conversation.assetId, '6b1d088757e4163d36abd1a3');
      expect(conversation.unreadCount, 0);
      expect(conversation.updatedAt!.toUtc(), DateTime.parse('2026-12-12T08:40:39.406Z'));
      expect(conversation.counterpart.id, '6b1d088557e4163d36abd198');
      expect(conversation.counterpart.type, 'customer');
      expect(conversation.counterpart.name, 'Claire Customer');
      expect(conversation.lastMessageText, isNull);
      expect(conversation.lastMessageAt, isNull);
    });

    test('conversations_page_customer: last message, unread and counterpart profession', () {
      final page = Paginated.fromJson(loadFixtureMap('conversations_page_customer'), ConversationModel.fromJson);
      expect(page.items, hasLength(1));
      expect(page.limit, 20);
      expect(page.total, 1);
      final conversation = page.items.single;
      expect(conversation.lastMessageText, 'Quotation: Water tank inspection & seal');
      expect(conversation.lastMessageAt!.toUtc(), DateTime.parse('2026-12-12T08:40:39.530Z'));
      expect(conversation.unreadCount, 2);
      expect(conversation.counterpart.type, 'technician');
      expect(conversation.counterpart.id, '6b1d088657e4163d36abd199');
      expect(conversation.counterpart.profession, 'Certified plumbers');
      expect(conversation.counterpart.isOnline, isFalse);
    });

    test('copyWith updates last message, unread and updatedAt; keeps the rest', () {
      final conversation = Paginated.fromJson(loadFixtureMap('conversations_page_customer'), ConversationModel.fromJson).items.single;
      final at = DateTime.utc(2027, 1, 1);
      final updated = conversation.copyWith(lastMessageText: 'Hi', lastMessageAt: at, unreadCount: 0);
      expect(updated.lastMessageText, 'Hi');
      expect(updated.lastMessageAt, at);
      expect(updated.updatedAt, at);
      expect(updated.unreadCount, 0);
      expect(updated.id, conversation.id);
      expect(updated.title, conversation.title);
      expect(updated.counterpart, same(conversation.counterpart));
      expect(updated.assetId, conversation.assetId);

      final unchanged = conversation.copyWith();
      expect(unchanged.lastMessageText, conversation.lastMessageText);
      expect(unchanged.unreadCount, 2);
      expect(unchanged.updatedAt, conversation.updatedAt);
    });
  });

  group('MessageModel', () {
    test('message_with_quotation: nested quotation', () {
      final message = MessageModel.fromJson(loadFixtureMap('message_with_quotation'));
      expect(message.id, '6b1d088757e4163d36abd1aa');
      expect(message.conversationId, '6b1d088757e4163d36abd1a4');
      expect(message.sender, 'provider');
      expect(message.senderId, '6b1d088657e4163d36abd199');
      expect(message.senderName, 'Tom Technician');
      expect(message.text, 'Quotation: Water tank inspection & seal');
      expect(message.attachments, isEmpty);
      expect(message.isRead, isFalse);
      expect(message.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:39.530Z'));
      final quotation = message.quotation!;
      expect(quotation.id, '6b1d088757e4163d36abd1a9');
      expect(quotation.status, 'sent');
      expect(quotation.isOpen, isTrue);
      expect(quotation.total, 487.6);
      expect(quotation.vatRate, 6);
      expect(quotation.provider!.id, '6b1d088657e4163d36abd199');
      expect(message.isMine('6b1d088657e4163d36abd199'), isTrue);
      expect(message.isMine('6b1d088557e4163d36abd198'), isFalse);
    });

    test('messages_page parses as a CursorPage', () {
      final page = CursorPage.fromJson(loadFixtureMap('messages_page'), MessageModel.fromJson);
      expect(page.items, hasLength(3));
      expect(page.nextCursor, isNull);
      expect(page.hasMore, isFalse);
      expect(page.items.map((m) => m.sender), ['customer', 'provider', 'provider']);
      expect(page.items.first.text, 'Hello, can you inspect my water tank?');
      expect(page.items.first.quotation, isNull);
      expect(page.items.first.senderName, 'Claire Customer');
      expect(page.items.last.quotation, isNotNull);
      expect(page.items.last.id, '6b1d088757e4163d36abd1aa');
    });

    test('copyWith replaces quotation and isRead only', () {
      final message = MessageModel.fromJson(loadFixtureMap('message_with_quotation'));
      const accepted = QuotationModel(id: 'q', title: 'Q', status: 'accepted', total: 1);
      final updated = message.copyWith(quotation: accepted, isRead: true);
      expect(updated.quotation, same(accepted));
      expect(updated.isRead, isTrue);
      expect(updated.id, message.id);
      expect(updated.text, message.text);
      expect(updated.createdAt, message.createdAt);
      final same0 = message.copyWith();
      expect(same0.quotation, same(message.quotation));
      expect(same0.isRead, isFalse);
    });

    test('attachments parse and isImage', () {
      final message = MessageModel.fromJson({
        'id': 'm',
        'conversationId': 'c',
        'sender': 'customer',
        'senderId': 'u',
        'attachments': [
          {'key': 'k1', 'url': 'http://x/1.png', 'name': '1.png', 'contentType': 'image/png'},
          {'key': 'k2', 'name': 'doc.pdf', 'contentType': 'application/pdf'},
        ],
      });
      expect(message.attachments, hasLength(2));
      expect(message.attachments.first.key, 'k1');
      expect(message.attachments.first.url, 'http://x/1.png');
      expect(message.attachments.first.isImage, isTrue);
      expect(message.attachments.last.isImage, isFalse);
      expect(const MessageAttachment(key: 'k').isImage, isFalse);
    });
  });
}
