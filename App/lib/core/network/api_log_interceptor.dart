import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Debug-only console log of every API call:
///
/// ```
/// 🔵 GET     ➜ http://10.10.14.189:5000/api/v1/jobs?page=1
/// ✅ GET     ⇠ 200 /jobs (142 ms)
/// { "items": [...] }
/// ```
///
/// Secrets (passwords, tokens) are masked; long bodies are cut.
class ApiLogInterceptor extends Interceptor {
  ApiLogInterceptor({this.maxBodyChars = 2000, void Function(String line)? printer})
      : _print = printer ?? debugPrint;

  final int maxBodyChars;
  final void Function(String line) _print;

  static const _startKey = '_logStart';
  static const _secretKeys = {
    'password',
    'currentPassword',
    'newPassword',
    'confirmPassword',
    'token',
    'accessToken',
    'refreshToken',
    'otp',
  };

  static const _labels = {
    'GET': '🔵 GET   ',
    'POST': '🟢 CREATE',
    'PUT': '🟠 UPDATE',
    'PATCH': '🟡 PATCH ',
    'DELETE': '🔴 DELETE',
  };

  static String label(String method) => _labels[method.toUpperCase()] ?? '⚪ ${method.toUpperCase()}';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startKey] = DateTime.now().millisecondsSinceEpoch;
    final buffer = StringBuffer('${label(options.method)} ➜ ${options.uri}');
    final body = _format(options.data);
    if (body != null) buffer.write('\n   body: $body');
    _print(buffer.toString());
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    final options = response.requestOptions;
    final buffer = StringBuffer('✅ ${label(options.method)} ⇠ ${response.statusCode} ${options.path} (${_elapsed(options)})');
    final body = _format(response.data);
    if (body != null) buffer.write('\n$body');
    _print(buffer.toString());
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final status = err.response?.statusCode;
    final buffer = StringBuffer(
      '❌ ${label(options.method)} ⇠ ${status ?? err.type.name} ${options.uri} (${_elapsed(options)})',
    );
    final body = _format(err.response?.data);
    if (body != null) {
      buffer.write('\n$body');
    } else if (err.message != null) {
      buffer.write('\n   ${err.message}');
    }
    _print(buffer.toString());
    handler.next(err);
  }

  String _elapsed(RequestOptions options) {
    final start = options.extra[_startKey];
    if (start is! int) return '? ms';
    return '${DateTime.now().millisecondsSinceEpoch - start} ms';
  }

  String? _format(Object? data) {
    if (data == null) return null;
    String text;
    if (data is FormData) {
      text = 'FormData(fields: ${data.fields.map((e) => e.key).toList()}, files: ${data.files.map((e) => e.key).toList()})';
    } else if (data is List<int> || data is Stream) {
      text = '<binary>';
    } else if (data is Map || data is List) {
      try {
        text = const JsonEncoder.withIndent('  ').convert(_mask(data));
      } catch (_) {
        text = data.toString();
      }
    } else {
      text = data.toString();
    }
    if (text.isEmpty) return null;
    return text.length > maxBodyChars ? '${text.substring(0, maxBodyChars)}… (${text.length} chars)' : text;
  }

  Object? _mask(Object? value) {
    if (value is Map) {
      return {
        for (final entry in value.entries)
          entry.key.toString(): _secretKeys.contains(entry.key) && entry.value != null ? '***' : _mask(entry.value),
      };
    }
    if (value is List) return value.map(_mask).toList();
    return value;
  }
}
