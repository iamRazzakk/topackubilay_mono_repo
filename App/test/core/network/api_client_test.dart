import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart' hide Response;
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/constants/api_endpoints.dart';
import 'package:topackubilay/core/constants/app_strings.dart';
import 'package:topackubilay/core/network/api_client.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/user_model.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';

const _base = 'https://api.test/api/v1';

void main() {
  late FakeHttpAdapter adapter;
  late MockStorageService storage;

  ApiClient makeClient(FakeHandler handler, {String? accessToken = 'access-1', String? refreshToken = 'refresh-1'}) {
    adapter = FakeHttpAdapter(handler);
    storage = inMemoryStorage(accessToken: accessToken, refreshToken: refreshToken);
    return ApiClient(storage, baseUrl: _base, httpAdapter: adapter)..onInit();
  }

  Future<ApiException> catchApi(Future<Object?> future) async {
    try {
      await future;
    } on ApiException catch (error) {
      return error;
    }
    fail('expected ApiException');
  }

  setUpAll(registerFallbacks);
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  group('envelope', () {
    test('unwraps data', () async {
      final client = makeClient((_) async => FakeReply(200, envelope({'id': 'x1', 'name': 'A'})));
      final result = await client.get('/thing', map: Mappers.object((json) => json['name']));
      expect(result, 'A');
      expect(adapter.requests.single.method, 'GET');
      expect(adapter.requests.single.uri.toString(), '$_base/thing');
    });

    test('Mappers.none returns raw data', () async {
      final client = makeClient((_) async => FakeReply(200, envelope([1, 2])));
      expect(await client.post('/x', map: Mappers.none), [1, 2]);
    });

    test('success:false with 200 → ApiException with server message', () async {
      final client = makeClient((_) async => const FakeReply(200, {'success': false, 'message': 'Nope', 'data': null}));
      final error = await catchApi(client.get('/thing', map: Mappers.none));
      expect(error.message, 'Nope');
      expect(error.statusCode, 200);
    });

    test('validation error envelope → fieldErrors', () async {
      final client = makeClient((_) async => FakeReply(422, loadFixture('error_validation_envelope')));
      final error = await catchApi(client.post('/auth/login', body: {'email': 'bad'}, map: Mappers.none, skipAuth: true));
      expect(error.statusCode, 422);
      expect(error.isValidation, isTrue);
      expect(error.message, 'Enter a valid email address');
      expect(error.fieldErrors['email'], 'Enter a valid email address');
      expect(error.fieldError('password'), 'Password is required');
    });

    for (final status in [400, 403, 404, 409, 500, 503]) {
      test('$status → ApiException with statusCode', () async {
        final client = makeClient((_) async => FakeReply(status, {'success': false, 'message': 'Err $status'}));
        final error = await catchApi(client.get('/thing', map: Mappers.none));
        expect(error.statusCode, status);
        expect(error.message, 'Err $status');
        expect(error.isNetwork, isFalse);
      });
    }

    test('error without body message → generic message', () async {
      final client = makeClient((_) async => const FakeReply(500, null));
      final error = await catchApi(client.get('/thing', map: Mappers.none));
      expect(error.statusCode, 500);
      expect(error.message, AppStrings.genericError);
    });

    test('connection error → isNetwork', () async {
      final client = makeClient((request) async =>
          throw DioException(requestOptions: request, type: DioExceptionType.connectionError));
      final error = await catchApi(client.get('/thing', map: Mappers.none));
      expect(error.isNetwork, isTrue);
      expect(error.message, AppStrings.noInternet);
      expect(error.statusCode, isNull);
    });

    test('mapper throwing is not swallowed as ApiException', () async {
      final client = makeClient((_) async => FakeReply(200, envelope({'a': 1})));
      await expectLater(client.get('/x', map: (_) => throw StateError('bad')), throwsStateError);
    });
  });

  group('headers and query', () {
    test('sends Bearer token from storage', () async {
      final client = makeClient((_) async => FakeReply(200, envelope(null)));
      await client.get('/me', map: Mappers.none);
      expect(adapter.requests.single.headers['Authorization'], 'Bearer access-1');
    });

    test('no token → no Authorization header', () async {
      final client = makeClient((_) async => FakeReply(200, envelope(null)), accessToken: null);
      await client.get('/me', map: Mappers.none);
      expect(adapter.requests.single.headers.containsKey('Authorization'), isFalse);
    });

    test('skipAuth omits Authorization header', () async {
      final client = makeClient((_) async => FakeReply(200, envelope(null)));
      await client.post('/auth/login', body: {'a': 1}, map: Mappers.none, skipAuth: true);
      expect(adapter.requests.single.headers.containsKey('Authorization'), isFalse);
    });

    test('Idempotency-Key header sent when given', () async {
      final client = makeClient((_) async => FakeReply(200, envelope(null)));
      final key = ApiClient.newIdempotencyKey();
      await client.post('/pay', body: {}, map: Mappers.none, idempotencyKey: key);
      expect(adapter.requests.single.headers['Idempotency-Key'], key);
      await client.post('/other', body: {}, map: Mappers.none);
      expect(adapter.requests.last.headers.containsKey('Idempotency-Key'), isFalse);
    });

    test('newIdempotencyKey is a unique uuid', () {
      final a = ApiClient.newIdempotencyKey();
      final b = ApiClient.newIdempotencyKey();
      expect(a, isNot(b));
      expect(a, matches(RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[0-9a-f]{4}-[0-9a-f]{12}$')));
    });

    test('null and empty query values are removed', () async {
      final client = makeClient((_) async => FakeReply(200, envelope(null)));
      await client.get('/jobs', query: {'page': 2, 'status': null, 'search': '', 'role': 'customer'}, map: Mappers.none);
      expect(adapter.requests.single.queryParameters, {'page': 2, 'role': 'customer'});
    });

    test('put / patch / delete use the right method', () async {
      final client = makeClient((_) async => FakeReply(200, envelope(null)));
      await client.put('/a', body: {'x': 1}, map: Mappers.none);
      await client.patch('/b', body: {'x': 1}, map: Mappers.none);
      await client.delete('/c', map: Mappers.none);
      expect(adapter.requests.map((r) => r.method), ['PUT', 'PATCH', 'DELETE']);
    });
  });

  group('silent refresh', () {
    final refreshData = loadFixtureMap('auth_session_customer');

    FakeHandler refreshingHandler({required bool refreshOk, Duration refreshDelay = Duration.zero}) => (request) async {
          if (request.path == ApiEndpoints.refresh) {
            await Future<void>.delayed(refreshDelay);
            return refreshOk ? FakeReply(200, envelope(refreshData)) : const FakeReply(401, {'success': false, 'message': 'Expired'});
          }
          if (request.headers['Authorization'] == 'Bearer ${refreshData['token']}') {
            return FakeReply(200, envelope({'path': request.path}));
          }
          return const FakeReply(401, {'success': false, 'message': 'Unauthorized'});
        };

    test('401 → one refresh, retry succeeds, tokens saved, onSessionRefreshed called', () async {
      final client = makeClient(refreshingHandler(refreshOk: true));
      AuthSession? refreshed;
      var expired = 0;
      client.onSessionRefreshed = (session) => refreshed = session;
      client.onSessionExpired = () => expired++;

      final result = await client.get('/me', map: Mappers.object((json) => json['path']));

      expect(result, '/me');
      final refreshCalls = adapter.requests.where((r) => r.path == ApiEndpoints.refresh).toList();
      expect(refreshCalls, hasLength(1));
      expect(refreshCalls.single.method, 'POST');
      expect(refreshCalls.single.data, {'refreshToken': 'refresh-1'});
      expect(refreshCalls.single.headers.containsKey('Authorization'), isFalse);
      expect(adapter.requests.where((r) => r.path == '/me'), hasLength(2));
      verify(() => storage.saveTokens(accessToken: 'test-access-token', refreshToken: 'test-refresh-token')).called(1);
      expect(storage.accessToken, 'test-access-token');
      expect(refreshed?.token, 'test-access-token');
      expect(refreshed?.user.email, isNotEmpty);
      expect(expired, 0);
    });

    test('two parallel 401s share one refresh', () async {
      final client = makeClient(refreshingHandler(refreshOk: true, refreshDelay: const Duration(milliseconds: 20)));
      var refreshedCount = 0;
      client.onSessionRefreshed = (_) => refreshedCount++;

      final results = await Future.wait([
        client.get('/a', map: Mappers.object((json) => json['path'])),
        client.get('/b', map: Mappers.object((json) => json['path'])),
      ]);

      expect(results, ['/a', '/b']);
      expect(adapter.requests.where((r) => r.path == ApiEndpoints.refresh), hasLength(1));
      expect(refreshedCount, 1);
    });

    test('refresh refused → onSessionExpired and ApiException(401)', () async {
      final client = makeClient(refreshingHandler(refreshOk: false));
      var expired = 0;
      AuthSession? refreshed;
      client.onSessionExpired = () => expired++;
      client.onSessionRefreshed = (session) => refreshed = session;

      final error = await catchApi(client.get('/me', map: Mappers.none));

      expect(error.statusCode, 401);
      expect(error.isUnauthorized, isTrue);
      expect(expired, 1);
      expect(refreshed, isNull);
      expect(adapter.requests.where((r) => r.path == ApiEndpoints.refresh), hasLength(1));
      verifyNever(() => storage.saveTokens(accessToken: any(named: 'accessToken'), refreshToken: any(named: 'refreshToken')));
    });

    test('no refresh token → no refresh attempt', () async {
      final client = makeClient(refreshingHandler(refreshOk: true), refreshToken: null);
      var expired = 0;
      client.onSessionExpired = () => expired++;
      final error = await catchApi(client.get('/me', map: Mappers.none));
      expect(error.statusCode, 401);
      expect(adapter.requests.where((r) => r.path == ApiEndpoints.refresh), isEmpty);
      expect(expired, 0);
    });

    test('skipAuth request with 401 does not refresh', () async {
      final client = makeClient(refreshingHandler(refreshOk: true));
      final error = await catchApi(client.post('/auth/login', body: {}, map: Mappers.none, skipAuth: true));
      expect(error.statusCode, 401);
      expect(error.message, 'Unauthorized');
      expect(adapter.requests.where((r) => r.path == ApiEndpoints.refresh), isEmpty);
    });

    test('retry that still 401s does not loop', () async {
      final client = makeClient((request) async {
        if (request.path == ApiEndpoints.refresh) return FakeReply(200, envelope(refreshData));
        return const FakeReply(401, {'success': false, 'message': 'Still no'});
      });
      final error = await catchApi(client.get('/me', map: Mappers.none));
      expect(error.statusCode, 401);
      expect(adapter.requests.where((r) => r.path == ApiEndpoints.refresh), hasLength(1));
      expect(adapter.requests.where((r) => r.path == '/me'), hasLength(2));
    });
  });

  group('Mappers', () {
    test('page parses an offset page fixture', () {
      final page = Mappers.page((json) => json['id'] as String)(loadFixture('notifications_page'));
      expect(page, isA<Paginated<String>>());
      expect(page.items, hasLength(7));
      expect(page.page, 1);
      expect(page.total, 7);
      expect(page.totalPages, 1);
      expect(page.hasMore, isFalse);
    });

    test('cursor parses a cursor page fixture', () {
      final page = Mappers.cursor((json) => json['id'] as String)(loadFixture('messages_page'));
      expect(page, isA<CursorPage<String>>());
      expect(page.items, hasLength(3));
      expect(page.nextCursor, isNull);
      expect(page.hasMore, isFalse);
    });

    test('list parses a list fixture', () {
      final list = Mappers.list((json) => json['id'])(loadFixture('service_categories'));
      expect(list, hasLength(7));
      expect(list.every((id) => id != null), isTrue);
    });

    test('list / object tolerate wrong shapes', () {
      expect(Mappers.list((json) => json)(null), isEmpty);
      expect(Mappers.object((json) => json)('text'), isEmpty);
      expect(Mappers.page((json) => json)(null).items, isEmpty);
    });
  });

  group('getBytes', () {
    test('returns bytes, errors map to ApiException', () async {
      final client = makeClient((request) async =>
          request.path == '/ok' ? const FakeReply(200, 'pdf') : const FakeReply(404, {'success': false, 'message': 'Gone'}));
      final bytes = await client.getBytes('/ok');
      expect(String.fromCharCodes(bytes), '"pdf"');
      final error = await catchApi(client.getBytes('/missing'));
      expect(error.statusCode, 404);
    });
  });
}
