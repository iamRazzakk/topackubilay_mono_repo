import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// A reply from [FakeHttpAdapter]: a status and a JSON body.
class FakeReply {
  const FakeReply(this.statusCode, this.body);

  final int statusCode;
  final Object? body;
}

typedef FakeHandler = Future<FakeReply> Function(RequestOptions request);

/// In-memory transport for Dio: records every request and answers with
/// [handler]. Use it through `ApiClient(storage, httpAdapter: ...)`.
class FakeHttpAdapter implements HttpClientAdapter {
  FakeHttpAdapter(this.handler);

  FakeHandler handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final reply = await handler(options);
    return ResponseBody.fromString(
      jsonEncode(reply.body),
      reply.statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
