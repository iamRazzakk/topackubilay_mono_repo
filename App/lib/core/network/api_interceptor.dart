import 'dart:async';

import 'package:dio/dio.dart';

import '../../data/models/user_model.dart';
import '../constants/api_endpoints.dart';
import 'api_client.dart';
import 'api_response.dart';

/// Adds `Authorization: Bearer <token>`; on a 401 refreshes once (single-flight,
/// shared by every request that failed at the same time) and retries.
class ApiInterceptor extends Interceptor {
  ApiInterceptor(this._client);

  static const String skipAuthKey = 'skipAuth';
  static const String _retriedKey = 'retriedAfterRefresh';

  final ApiClient _client;
  Completer<String?>? _refreshing;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final skip = options.extra[skipAuthKey] == true;
    final token = _client.storage.accessToken;
    if (!skip && token != null && token.isNotEmpty) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final error = err;
    final options = error.requestOptions;
    final shouldRefresh = error.response?.statusCode == 401 &&
        options.extra[skipAuthKey] != true &&
        options.extra[_retriedKey] != true &&
        (_client.storage.refreshToken ?? '').isNotEmpty;
    if (!shouldRefresh) return handler.next(error);

    final newToken = await _refresh();
    if (newToken == null) {
      _client.onSessionExpired?.call();
      return handler.next(error);
    }
    try {
      options.extra[_retriedKey] = true;
      options.headers['Authorization'] = 'Bearer $newToken';
      final response = await _client.dio.fetch<Object?>(options);
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String?> _refresh() {
    final running = _refreshing;
    if (running != null) return running.future;
    final completer = Completer<String?>();
    _refreshing = completer;
    () async {
      try {
        final response = await _client.dio.post<Object?>(
          ApiEndpoints.refresh,
          data: {'refreshToken': _client.storage.refreshToken},
          options: Options(extra: {skipAuthKey: true}),
        );
        final body = asMap(response.data);
        final session = AuthSession.fromJson(asMap(body['data']));
        await _client.storage.saveTokens(accessToken: session.token, refreshToken: session.refreshToken);
        _client.onSessionRefreshed?.call(session);
        completer.complete(session.token);
      } catch (_) {
        completer.complete(null);
      } finally {
        _refreshing = null;
      }
    }();
    return completer.future;
  }
}
