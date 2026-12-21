import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_client.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';

const testBaseUrl = 'http://test/api/v1';

/// A real [ApiClient] over a [FakeHttpAdapter] that answers every request
/// with `envelope(data)`; set [data] (or [handler]) per test.
class RepoHarness {
  RepoHarness({String? refreshToken}) {
    adapter = FakeHttpAdapter((request) async => handler?.call(request) ?? FakeReply(200, envelope(data)));
    api = ApiClient(inMemoryStorage(accessToken: 't', refreshToken: refreshToken), baseUrl: testBaseUrl, httpAdapter: adapter)..onInit();
  }

  late final FakeHttpAdapter adapter;
  late final ApiClient api;

  /// The envelope's `data` for the next replies.
  Object? data;

  /// Overrides [data] when set.
  FakeReply? Function(RequestOptions request)? handler;

  List<RequestOptions> get requests => adapter.requests;

  RequestOptions get last => adapter.requests.last;

  /// Uses fixture [name] as the reply and returns it.
  dynamic reply(String name) => data = loadFixture(name);
}

/// Asserts method, path (relative to the base URL), query, body and auth of [request].
void expectRequest(
  RequestOptions request, {
  required String method,
  required String path,
  Map<String, dynamic>? query,
  Object? body = const _Unset(),
  bool skipAuth = false,
  bool idempotent = false,
}) {
  expect(request.method, method, reason: 'method');
  expect(request.path, path, reason: 'path');
  expect(request.uri.toString(), startsWith('$testBaseUrl$path'), reason: 'full url');
  expect(request.queryParameters, query ?? <String, dynamic>{}, reason: 'query');
  if (body is! _Unset) expect(request.data, body, reason: 'body');
  if (skipAuth) {
    expect(request.extra['skipAuth'], isTrue, reason: 'skipAuth');
    expect(request.headers.containsKey('Authorization'), isFalse, reason: 'no auth header');
  } else {
    expect(request.extra['skipAuth'], isNot(true), reason: 'skipAuth');
    expect(request.headers['Authorization'], 'Bearer t', reason: 'auth header');
  }
  if (idempotent) {
    final key = request.headers['Idempotency-Key'];
    expect(key, isA<String>(), reason: 'Idempotency-Key');
    expect((key as String).isNotEmpty, isTrue, reason: 'Idempotency-Key');
  } else {
    expect(request.headers.containsKey('Idempotency-Key'), isFalse, reason: 'no Idempotency-Key');
  }
}

class _Unset {
  const _Unset();
}
