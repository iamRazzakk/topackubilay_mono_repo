import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/notification_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('notifications_page: items, meta and unreadCount', () {
    final page = NotificationsPage.fromJson(loadFixtureMap('notifications_page'));
    expect(page.unreadCount, 7);
    expect(page.page.items, hasLength(7));
    expect(page.page.total, 7);
    expect(page.page.limit, 10);
    expect(page.page.hasMore, isFalse);

    final first = page.page.items.first;
    expect(first.id, '6b1d088957e4163d36abd1c0');
    expect(first.type, 'review.received');
    expect(first.title, 'You received a new review');
    expect(first.body, '3-star review for "Water tank inspection & seal"');
    expect(first.data['reviewId'], '6b1d088957e4163d36abd1bf');
    expect(first.jobId, '6b1d088757e4163d36abd1ac');
    expect(first.conversationId, isNull);
    expect(first.isRead, isFalse);
    expect(first.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:41.346Z'));

    final chat = page.page.items.last;
    expect(chat.type, 'chat.message');
    expect(chat.conversationId, '6b1d088757e4163d36abd1a4');
    expect(chat.jobId, isNull);
    expect(page.page.items.map((n) => n.type), contains('quotation.received'));
  });

  test('markedRead returns a read copy with the same fields', () {
    final notification = NotificationsPage.fromJson(loadFixtureMap('notifications_page')).page.items.first;
    final read = notification.markedRead();
    expect(read.isRead, isTrue);
    expect(notification.isRead, isFalse);
    expect(read.id, notification.id);
    expect(read.type, notification.type);
    expect(read.title, notification.title);
    expect(read.body, notification.body);
    expect(read.data, notification.data);
    expect(read.createdAt, notification.createdAt);
  });

  test('missing data defaults to empty map', () {
    final notification = NotificationModel.fromJson({'id': 'n', 'type': 't', 'title': 'T'});
    expect(notification.data, isEmpty);
    expect(notification.jobId, isNull);
  });
}
