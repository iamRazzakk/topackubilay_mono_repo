import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/notification_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late NotificationRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = NotificationRepository(h.api);
  });

  test('list parses the page and the unread count', () async {
    final fixture = h.reply('notifications_page') as Map;

    final result = await repo.list(page: 2);

    expectRequest(h.last, method: 'GET', path: '/notifications', query: {'page': 2, 'limit': 10});
    final items = fixture['items'] as List;
    expect(result.page.items.length, items.length);
    expect(result.page.items.first.id, items.first['id']);
    expect(result.page.items.first.type, items.first['type']);
    expect(result.page.items.first.title, items.first['title']);
    expect(result.page.items.first.isRead, items.first['isRead']);
    expect(result.unreadCount, fixture['unreadCount']);
  });

  test('markRead with ids posts them', () async {
    h.data = null;

    await repo.markRead(ids: ['n1', 'n2']);

    expectRequest(h.last, method: 'POST', path: '/notifications/read', body: {'ids': ['n1', 'n2']});
  });

  test('markRead without ids posts an empty body (all)', () async {
    h.data = null;

    await repo.markRead();

    expectRequest(h.last, method: 'POST', path: '/notifications/read', body: <String, dynamic>{});
  });

  test('delete sends DELETE /notifications/:id', () async {
    h.data = null;

    await repo.delete('n1');

    expectRequest(h.last, method: 'DELETE', path: '/notifications/n1');
  });

  test('registerDevice posts token and platform', () async {
    h.data = null;

    await repo.registerDevice('fcm-token', 'android');

    expectRequest(h.last, method: 'POST', path: '/devices', body: {'token': 'fcm-token', 'platform': 'android'});
  });

  test('removeDevice sends DELETE /devices/:token', () async {
    h.data = null;

    await repo.removeDevice('fcm-token');

    expectRequest(h.last, method: 'DELETE', path: '/devices/fcm-token');
  });
}
