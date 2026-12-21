import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';

import '../../helpers/fake_http_adapter.dart';
import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late UploadRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = UploadRepository(h.api);
  });

  test('presign posts purpose, type, size and name', () async {
    final fixture = h.reply('upload_presign') as Map;

    final grant = await repo.presign(purpose: UploadPurpose.assetImage, contentType: 'image/png', size: 1234, fileName: 'tank.png');

    expectRequest(h.last,
        method: 'POST',
        path: '/uploads/presign',
        body: {'purpose': 'asset_image', 'contentType': 'image/png', 'size': 1234, 'fileName': 'tank.png'});
    expect(grant.url, fixture['url']);
    expect(grant.key, fixture['key']);
    expect(grant.method, fixture['method']);
    expect(grant.headers, fixture['headers']);
    expect(grant.fileName, fixture['fileName']);
  });

  test('upload presigns, PUTs the bytes to the presigned url and returns the key', () async {
    final fixture = h.reply('upload_presign') as Map;
    final bytes = List<int>.generate(10, (i) => i);

    final file = await repo.upload(purpose: UploadPurpose.assetImage, bytes: bytes, fileName: 'tank.png');

    expect(h.requests, hasLength(2));
    expectRequest(h.requests[0],
        method: 'POST',
        path: '/uploads/presign',
        body: {'purpose': 'asset_image', 'contentType': 'image/png', 'size': 10, 'fileName': 'tank.png'});
    final put = h.requests[1];
    expect(put.method, 'PUT');
    expect(put.uri.toString(), fixture['url']);
    expect(put.contentType, 'image/png');
    expect(put.headers[Headers.contentLengthHeader], 10);
    expect(put.headers.containsKey('Authorization'), isFalse);
    expect(put.extra['skipAuth'], isTrue);
    final sent = await (put.data as Stream<List<int>>).expand((chunk) => chunk).toList();
    expect(sent, bytes);
    expect(file.key, fixture['key']);
    expect(file.name, 'tank.png');
    expect(file.contentType, 'image/png');
  });

  test('upload uses the explicit content type', () async {
    h.reply('upload_presign');

    final file = await repo.upload(purpose: UploadPurpose.cbeDocument, bytes: [1, 2], fileName: 'doc', contentType: 'application/pdf');

    expect((h.requests[0].data as Map)['contentType'], 'application/pdf');
    expect(h.requests[1].contentType, 'application/pdf');
    expect(file.contentType, 'application/pdf');
  });

  test('upload surfaces a failed PUT as ApiException', () async {
    final fixture = h.reply('upload_presign') as Map;
    h.handler = (request) => request.method == 'PUT' ? const FakeReply(403, {'message': 'denied'}) : null;
    expect(fixture['url'], isNotEmpty);

    await expectLater(
      repo.upload(purpose: UploadPurpose.avatar, bytes: [1], fileName: 'a.jpg'),
      throwsA(isA<ApiException>()),
    );
  });

  test('urlFor gets the url for a key', () async {
    h.data = {'url': 'https://cdn.example/k.png'};

    final url = await repo.urlFor('asset_image/k.png');

    expectRequest(h.last, method: 'GET', path: '/uploads/url', query: {'key': 'asset_image/k.png'});
    expect(url, 'https://cdn.example/k.png');
  });

  test('contentTypeFor maps extensions', () {
    expect(UploadRepository.contentTypeFor('a.JPG'), 'image/jpeg');
    expect(UploadRepository.contentTypeFor('a.jpeg'), 'image/jpeg');
    expect(UploadRepository.contentTypeFor('a.png'), 'image/png');
    expect(UploadRepository.contentTypeFor('a.webp'), 'image/webp');
    expect(UploadRepository.contentTypeFor('a.heic'), 'image/heic');
    expect(UploadRepository.contentTypeFor('a.gif'), 'image/gif');
    expect(UploadRepository.contentTypeFor('a.pdf'), 'application/pdf');
    expect(UploadRepository.contentTypeFor('a.zip'), 'application/octet-stream');
  });
}
