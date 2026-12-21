import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile, Response;
import 'package:uuid/uuid.dart';

import '../../data/models/user_model.dart';
import '../config/app_config.dart';
import '../services/storage_service.dart';
import 'api_exception.dart';
import 'api_interceptor.dart';
import 'api_response.dart';

/// Turns the envelope's `data` into a typed value.
typedef Mapper<T> = T Function(Object? data);

/// Ready-made [Mapper]s.
class Mappers {
  Mappers._();

  /// Keeps `data` as is (or ignores it: `map: Mappers.none` for void calls).
  static Object? none(Object? data) => data;

  static Mapper<T> object<T>(T Function(JsonMap json) fromJson) => (data) => fromJson(asMap(data));

  static Mapper<List<T>> list<T>(T Function(JsonMap json) fromJson) => (data) => asMapList(data).map(fromJson).toList();

  static Mapper<Paginated<T>> page<T>(T Function(JsonMap json) fromJson) => (data) => Paginated.fromJson(asMap(data), fromJson);

  static Mapper<CursorPage<T>> cursor<T>(T Function(JsonMap json) fromJson) => (data) => CursorPage.fromJson(asMap(data), fromJson);
}

/// Dio wrapper: base URL, auth header + silent refresh ([ApiInterceptor]),
/// unwraps `{ success, message, data }`, and turns every failure into [ApiException].
class ApiClient extends GetxService {
  ApiClient(this.storage, {String? baseUrl, HttpClientAdapter? httpAdapter})
      : baseUrl = baseUrl ?? AppConfig.apiBaseUrl,
        _httpAdapter = httpAdapter; // ignore: prefer_initializing_formals

  final StorageService storage;
  final String baseUrl;
  final HttpClientAdapter? _httpAdapter;
  late final Dio dio;

  /// Called after a silent refresh (SessionService saves the user and reconnects the socket).
  void Function(AuthSession session)? onSessionRefreshed;

  /// Called when the refresh token is refused (SessionService signs out).
  void Function()? onSessionExpired;

  static const _uuid = Uuid();

  /// One key per user action for money-moving POSTs.
  static String newIdempotencyKey() => _uuid.v4();

  @override
  void onInit() {
    super.onInit();
    dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: AppConfig.connectTimeout,
      receiveTimeout: AppConfig.receiveTimeout,
      headers: {'Accept': 'application/json'},
      responseType: ResponseType.json,
    ));
    final adapter = _httpAdapter;
    if (adapter != null) dio.httpClientAdapter = adapter;
    dio.interceptors.add(ApiInterceptor(this));
  }

  Future<T> get<T>(String path, {Map<String, dynamic>? query, required Mapper<T> map, bool skipAuth = false}) =>
      _send('GET', path, query: query, map: map, skipAuth: skipAuth);

  Future<T> post<T>(String path, {Object? body, Map<String, dynamic>? query, required Mapper<T> map, bool skipAuth = false, String? idempotencyKey}) =>
      _send('POST', path, body: body, query: query, map: map, skipAuth: skipAuth, idempotencyKey: idempotencyKey);

  Future<T> put<T>(String path, {Object? body, required Mapper<T> map}) => _send('PUT', path, body: body, map: map);

  Future<T> patch<T>(String path, {Object? body, required Mapper<T> map}) => _send('PATCH', path, body: body, map: map);

  Future<T> delete<T>(String path, {Object? body, Map<String, dynamic>? query, required Mapper<T> map}) =>
      _send('DELETE', path, body: body, query: query, map: map);

  /// Raw bytes (invoice PDF).
  Future<List<int>> getBytes(String path) async {
    try {
      final response = await dio.get<List<int>>(path, options: Options(responseType: ResponseType.bytes));
      return response.data ?? <int>[];
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  /// PUT a file to a presigned upload URL (outside the API envelope, no auth header).
  Future<void> putFile(String url, List<int> bytes, {required String contentType, Map<String, String>? headers}) async {
    try {
      await dio.put<void>(
        url,
        data: Stream.fromIterable([bytes]),
        options: Options(
          headers: {...?headers, Headers.contentTypeHeader: contentType, Headers.contentLengthHeader: bytes.length},
          sendTimeout: AppConfig.uploadTimeout,
          extra: {ApiInterceptor.skipAuthKey: true},
        ),
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<T> _send<T>(
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    required Mapper<T> map,
    bool skipAuth = false,
    String? idempotencyKey,
  }) async {
    try {
      final response = await dio.request<Object?>(
        path,
        data: body,
        queryParameters: query?..removeWhere((_, value) => value == null || value == ''),
        options: Options(
          method: method,
          headers: {'Idempotency-Key': ?idempotencyKey},
          extra: {ApiInterceptor.skipAuthKey: skipAuth},
          sendTimeout: body is FormData ? AppConfig.uploadTimeout : null,
        ),
      );
      final envelope = response.data;
      if (envelope is Map && envelope['success'] == false) {
        throw ApiException.fromBody(envelope, statusCode: response.statusCode);
      }
      return map(envelope is Map ? envelope['data'] : envelope);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}
