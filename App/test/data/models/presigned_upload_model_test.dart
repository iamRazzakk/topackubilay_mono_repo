import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('upload_presign', () {
    final upload = PresignedUpload.fromJson(loadFixtureMap('upload_presign'));
    expect(upload.url, startsWith('http://localhost:9000/belwork-private/asset_image/'));
    expect(upload.key, 'asset_image/6b1d088557e4163d36abd198/24eb3d51-3bdc-4063-a229-aae2d6182021.png');
    expect(upload.method, 'PUT');
    expect(upload.headers, {'Content-Type': 'image/png'});
    expect(upload.fileName, 'tank.png');
  });

  test('defaults: method PUT, empty headers, headers stringified', () {
    final upload = PresignedUpload.fromJson({'url': 'u', 'key': 'k', 'headers': {'Content-Length': 12}});
    expect(upload.method, 'PUT');
    expect(upload.headers, {'Content-Length': '12'});
    expect(upload.fileName, '');
    expect(PresignedUpload.fromJson({'url': 'u', 'key': 'k'}).headers, isEmpty);
  });

  test('UploadedFile.toJson', () {
    const file = UploadedFile(key: 'k', name: 'a.png', contentType: 'image/png');
    expect(file.toJson(), {'key': 'k', 'name': 'a.png', 'contentType': 'image/png'});
  });
}
