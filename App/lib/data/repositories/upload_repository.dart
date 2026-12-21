import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/presigned_upload_model.dart';

/// Upload purposes accepted by the backend.
class UploadPurpose {
  UploadPurpose._();

  static const avatar = 'avatar';
  static const cbeDocument = 'cbe_document';
  static const assetImage = 'asset_image';
  static const jobEvidence = 'job_evidence';
  static const chatAttachment = 'chat_attachment';
}

class UploadRepository {
  UploadRepository(this._api);

  final ApiClient _api;

  Future<PresignedUpload> presign({required String purpose, required String contentType, required int size, required String fileName}) =>
      _api.post(
        ApiEndpoints.uploadPresign,
        body: {'purpose': purpose, 'contentType': contentType, 'size': size, 'fileName': fileName},
        map: Mappers.object(PresignedUpload.fromJson),
      );

  /// Presign, PUT the bytes, return the key to send to the API.
  Future<UploadedFile> upload({required String purpose, required List<int> bytes, required String fileName, String? contentType}) async {
    final type = contentType ?? contentTypeFor(fileName);
    final grant = await presign(purpose: purpose, contentType: type, size: bytes.length, fileName: fileName);
    await _api.putFile(grant.url, bytes, contentType: type, headers: grant.headers);
    return UploadedFile(key: grant.key, name: fileName, contentType: type);
  }

  /// Readable URL for a stored key (signed for private files).
  Future<String> urlFor(String key) =>
      _api.get(ApiEndpoints.uploadUrl, query: {'key': key}, map: (data) => asString(asMap(data)['url']));

  static String contentTypeFor(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    return switch (extension) {
      'jpg' || 'jpeg' => 'image/jpeg',
      'png' => 'image/png',
      'webp' => 'image/webp',
      'heic' => 'image/heic',
      'gif' => 'image/gif',
      'pdf' => 'application/pdf',
      _ => 'application/octet-stream',
    };
  }
}
