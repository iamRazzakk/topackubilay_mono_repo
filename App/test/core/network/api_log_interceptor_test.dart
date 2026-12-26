import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_client.dart';
import 'package:topackubilay/core/network/api_log_interceptor.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/mocks.dart';

void main() {
  late List<String> lines;
  late FakeHttpAdapter adapter;
  late ApiClient client;

  setUp(() {
    lines = [];
    adapter = FakeHttpAdapter((_) async => const FakeReply(200, {'success': true, 'message': 'ok', 'data': {'id': 1}}));
    client = ApiClient(MockStorageService(), baseUrl: 'http://api.test/v1', httpAdapter: adapter, logRequests: false)..onInit();
    client.dio.interceptors.insert(0, ApiLogInterceptor(printer: lines.add));
  });

  test('labels each method with its emoji', () {
    expect(ApiLogInterceptor.label('GET'), contains('🔵 GET'));
    expect(ApiLogInterceptor.label('post'), contains('🟢 CREATE'));
    expect(ApiLogInterceptor.label('PUT'), contains('🟠 UPDATE'));
    expect(ApiLogInterceptor.label('PATCH'), contains('🟡 PATCH'));
    expect(ApiLogInterceptor.label('DELETE'), contains('🔴 DELETE'));
  });

  test('logs request URL, status, timing and response body', () async {
    await client.get('/jobs', query: {'page': 1}, map: (d) => d);
    expect(lines, hasLength(2));
    expect(lines[0], contains('🔵 GET'));
    expect(lines[0], contains('http://api.test/v1/jobs?page=1'));
    expect(lines[1], startsWith('✅'));
    expect(lines[1], contains('200 /jobs'));
    expect(lines[1], contains('ms)'));
    expect(lines[1], contains('"id": 1'));
  });

  test('masks secrets in request and response bodies', () async {
    adapter.handler = (_) async => const FakeReply(200, {'success': true, 'data': {'token': 'abc', 'refreshToken': 'def'}});
    await client.post('/auth/login', body: {'email': 'a@b.c', 'password': 'hunter2'}, map: (d) => d);
    final all = lines.join('\n');
    expect(all, contains('🟢 CREATE'));
    expect(all, contains('a@b.c'));
    expect(all, isNot(contains('hunter2')));
    expect(all, isNot(contains('abc')));
    expect(all, isNot(contains('def')));
  });

  test('logs failures with ❌ and the error body', () async {
    adapter.handler = (_) async => const FakeReply(422, {'success': false, 'message': 'Invalid email'});
    await expectLater(client.post('/auth/register', body: {}, map: (d) => d), throwsA(anything));
    expect(lines.last, startsWith('❌'));
    expect(lines.last, contains('422'));
    expect(lines.last, contains('Invalid email'));
  });

  test('cuts long bodies', () async {
    adapter.handler = (_) async => FakeReply(200, {'success': true, 'data': 'x' * 5000});
    await client.get('/big', map: (d) => d);
    expect(lines.last, contains('chars)'));
  });
}
