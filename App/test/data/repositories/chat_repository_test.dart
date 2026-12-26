import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';
import 'package:topackubilay/data/models/quotation_model.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late ChatRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = ChatRepository(h.api);
  });

  test('conversations gets a page of 20', () async {
    final fixture = h.reply('conversations_page_customer') as Map;

    final page = await repo.conversations(page: 2);

    expectRequest(h.last, method: 'GET', path: '/conversations', query: {'page': 2, 'limit': 20});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
  });

  test('conversation gets one', () async {
    final fixture = h.reply('conversation') as Map;

    final conversation = await repo.conversation('c1');

    expectRequest(h.last, method: 'GET', path: '/conversations/c1');
    expect(conversation.id, fixture['id']);
    expect(conversation.title, fixture['title']);
    expect(conversation.unreadCount, fixture['unreadCount']);
  });

  test('start posts only the given ids', () async {
    final fixture = h.reply('conversation') as Map;

    final conversation = await repo.start(providerType: 'technician', providerId: 'p1', assetId: 'as1');

    expectRequest(h.last,
        method: 'POST', path: '/conversations', body: {'providerType': 'technician', 'providerId': 'p1', 'assetId': 'as1'});
    expect(conversation.id, fixture['id']);
  });

  test('start as provider posts customerId', () async {
    h.reply('conversation');

    await repo.start(customerId: 'u1');

    expectRequest(h.last, method: 'POST', path: '/conversations', body: {'customerId': 'u1'});
  });

  test('messages sends limit 30 by default and parses the cursor page', () async {
    final fixture = h.reply('messages_page') as Map;

    final page = await repo.messages('c1');

    expectRequest(h.last, method: 'GET', path: '/conversations/c1/messages', query: {'limit': 30});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    // API pages are oldest → newest; the repository hands them over newest first.
    expect(page.items.first.id, items.last['id']);
    expect(page.items.first.text, items.last['text']);
    expect(page.items.last.id, items.first['id']);
    expect(page.nextCursor, fixture['nextCursor']);
  });

  test('messages sends before and limit', () async {
    h.reply('messages_page');

    await repo.messages('c1', before: 'm9', limit: 10);

    expectRequest(h.last, method: 'GET', path: '/conversations/c1/messages', query: {'before': 'm9', 'limit': 10});
  });

  test('send posts trimmed text and attachments', () async {
    final fixture = h.reply('message_with_quotation') as Map;

    final message = await repo.send('c1',
        text: '  hello  ', attachments: const [UploadedFile(key: 'k1', name: 'a.png', contentType: 'image/png')]);

    expectRequest(h.last, method: 'POST', path: '/conversations/c1/messages', body: {
      'text': 'hello',
      'attachments': [
        {'key': 'k1', 'name': 'a.png', 'contentType': 'image/png'},
      ],
    });
    expect(message.id, fixture['id']);
    expect(message.conversationId, fixture['conversationId']);
  });

  test('send skips blank text and empty attachments', () async {
    h.reply('message_with_quotation');

    await repo.send('c1', text: '   ');

    expectRequest(h.last, method: 'POST', path: '/conversations/c1/messages', body: <String, dynamic>{});
  });

  test('markRead posts to /read', () async {
    h.data = null;

    await repo.markRead('c1');

    expectRequest(h.last, method: 'POST', path: '/conversations/c1/read', body: null);
  });

  const draft = QuotationDraft(title: 'Fix', description: 'Seal', laborHours: 2, hourlyRate: 50, partsPrice: 10, materialCost: 5, vatRate: 21);
  final draftJson = {
    'title': 'Fix',
    'description': 'Seal',
    'laborHours': 2.0,
    'hourlyRate': 50.0,
    'partsPrice': 10.0,
    'materialCost': 5.0,
    'vatRate': 21,
  };

  test('sendQuotation posts the draft and parses a bare message', () async {
    final fixture = h.reply('message_with_quotation') as Map;

    final message = await repo.sendQuotation('c1', draft);

    expectRequest(h.last, method: 'POST', path: '/conversations/c1/quotations', body: draftJson);
    expect(message.id, fixture['id']);
    expect(message.quotation?.id, fixture['quotation']['id']);
  });

  test('sendQuotation unwraps { message }', () async {
    final fixture = h.reply('message_with_quotation') as Map;
    h.data = {'message': fixture};

    final message = await repo.sendQuotation('c1', draft);

    expect(message.id, fixture['id']);
    expect(message.quotation?.id, fixture['quotation']['id']);
  });

  test('withdrawQuotation posts and parses the quotation', () async {
    final quotation = (h.reply('message_with_quotation') as Map)['quotation'] as Map;
    h.data = quotation;

    final result = await repo.withdrawQuotation('q1');

    expectRequest(h.last, method: 'POST', path: '/quotations/q1/withdraw', body: null);
    expect(result.id, quotation['id']);
    expect(result.status, quotation['status']);
  });

  test('quotations gets the page and drops null status', () async {
    final fixture = h.reply('quotations_page') as Map;

    final page = await repo.quotations();

    expectRequest(h.last, method: 'GET', path: '/quotations', query: {'page': 1, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
  });

  test('quotations sends status', () async {
    h.reply('quotations_page');

    await repo.quotations(page: 2, status: 'PENDING');

    expectRequest(h.last, method: 'GET', path: '/quotations', query: {'page': 2, 'limit': 10, 'status': 'PENDING'});
  });
}
