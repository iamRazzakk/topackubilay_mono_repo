import 'package:dio/dio.dart';

import '../constants/app_strings.dart';

/// The only error type controllers see.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode, this.fieldErrors = const {}, this.isNetwork = false});

  /// Readable message (from the server when it sent one).
  final String message;
  final int? statusCode;

  /// Server validation errors: field → message (`errors: [{ field, message }]`).
  final Map<String, String> fieldErrors;

  /// No connection / timeout.
  final bool isNetwork;

  bool get isUnauthorized => statusCode == 401;
  bool get isForbidden => statusCode == 403;
  bool get isNotFound => statusCode == 404;
  bool get isConflict => statusCode == 409;
  bool get isValidation => statusCode == 400 || statusCode == 422;

  String? fieldError(String field) => fieldErrors[field];

  /// Maps a Dio error (and the backend error envelope) to an [ApiException].
  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(AppStrings.noInternet, isNetwork: true);
      default:
        break;
    }
    if (error.error is ApiException) return error.error as ApiException;
    final response = error.response;
    if (response == null) return ApiException(error.message ?? AppStrings.genericError, isNetwork: error.type == DioExceptionType.unknown);
    return ApiException.fromBody(response.data, statusCode: response.statusCode);
  }

  /// Builds an exception from an error body `{ success:false, message, errors }`.
  factory ApiException.fromBody(Object? body, {int? statusCode}) {
    var message = AppStrings.genericError;
    final fields = <String, String>{};
    if (body is Map) {
      final serverMessage = body['message'];
      if (serverMessage is String && serverMessage.trim().isNotEmpty) message = serverMessage;
      final errors = body['errors'];
      if (errors is List) {
        for (final item in errors) {
          if (item is Map && item['field'] != null && item['message'] != null) {
            fields.putIfAbsent(item['field'].toString(), () => item['message'].toString());
          }
        }
      }
    }
    return ApiException(message, statusCode: statusCode, fieldErrors: fields);
  }

  @override
  String toString() => 'ApiException($statusCode): $message';
}
