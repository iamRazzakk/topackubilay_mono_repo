import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/constants/app_strings.dart';
import 'package:topackubilay/core/network/api_exception.dart';

import '../../helpers/fixtures.dart';

void main() {
  final request = RequestOptions(path: '/x');

  DioException dio(DioExceptionType type, {int? status, Object? body, Object? error, String? message}) => DioException(
        requestOptions: request,
        type: type,
        error: error,
        message: message,
        response: status == null ? null : Response(requestOptions: request, statusCode: status, data: body),
      );

  group('status getters', () {
    test('flags follow statusCode', () {
      expect(const ApiException('m', statusCode: 401).isUnauthorized, isTrue);
      expect(const ApiException('m', statusCode: 403).isForbidden, isTrue);
      expect(const ApiException('m', statusCode: 404).isNotFound, isTrue);
      expect(const ApiException('m', statusCode: 409).isConflict, isTrue);
      expect(const ApiException('m', statusCode: 400).isValidation, isTrue);
      expect(const ApiException('m', statusCode: 422).isValidation, isTrue);
      const plain = ApiException('m', statusCode: 500);
      expect([plain.isUnauthorized, plain.isForbidden, plain.isNotFound, plain.isConflict, plain.isValidation], everyElement(isFalse));
      expect(plain.isNetwork, isFalse);
      expect(plain.fieldErrors, isEmpty);
    });

    test('toString includes status and message', () {
      expect(const ApiException('Boom', statusCode: 500).toString(), 'ApiException(500): Boom');
    });
  });

  group('fromBody', () {
    test('validation fixture → message and fieldErrors', () {
      final error = ApiException.fromBody(loadFixture('error_validation_envelope'), statusCode: 422);
      expect(error.message, 'Enter a valid email address');
      expect(error.statusCode, 422);
      expect(error.fieldErrors, {'email': 'Enter a valid email address', 'password': 'Password is required'});
      expect(error.fieldError('email'), 'Enter a valid email address');
      expect(error.fieldError('name'), isNull);
    });

    test('first error per field wins, malformed entries skipped', () {
      final error = ApiException.fromBody({
        'message': 'Bad',
        'errors': [
          {'field': 'email', 'message': 'first'},
          {'field': 'email', 'message': 'second'},
          {'field': 'name'},
          'junk',
        ],
      });
      expect(error.fieldErrors, {'email': 'first'});
    });

    test('blank / missing / non-map body → generic message', () {
      expect(ApiException.fromBody({'message': '   '}).message, AppStrings.genericError);
      expect(ApiException.fromBody({}).message, AppStrings.genericError);
      expect(ApiException.fromBody('oops', statusCode: 502).message, AppStrings.genericError);
      expect(ApiException.fromBody(null).statusCode, isNull);
    });
  });

  group('fromDio', () {
    for (final type in [
      DioExceptionType.connectionError,
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
    ]) {
      test('$type → network', () {
        final error = ApiException.fromDio(dio(type));
        expect(error.isNetwork, isTrue);
        expect(error.message, AppStrings.noInternet);
      });
    }

    test('badResponse → fromBody with status', () {
      final error = ApiException.fromDio(dio(DioExceptionType.badResponse, status: 404, body: {'success': false, 'message': 'Not found'}));
      expect(error.statusCode, 404);
      expect(error.message, 'Not found');
      expect(error.isNetwork, isFalse);
    });

    test('wrapped ApiException is returned as is', () {
      const inner = ApiException('inner', statusCode: 418);
      expect(ApiException.fromDio(dio(DioExceptionType.unknown, error: inner)), same(inner));
    });

    test('unknown without response → network with message', () {
      final error = ApiException.fromDio(dio(DioExceptionType.unknown, message: 'socket closed'));
      expect(error.isNetwork, isTrue);
      expect(error.message, 'socket closed');
    });

    test('cancel without response → not network, generic message', () {
      final error = ApiException.fromDio(dio(DioExceptionType.cancel));
      expect(error.isNetwork, isFalse);
      expect(error.message, isNotEmpty);
    });
  });
}
