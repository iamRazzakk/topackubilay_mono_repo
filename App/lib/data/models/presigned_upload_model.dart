import '../../core/network/api_response.dart';

/// `POST /uploads/presign`: PUT the bytes to [url] with [headers], then send [key] to the API.
class PresignedUpload {
  const PresignedUpload({required this.url, required this.key, required this.method, this.headers = const {}, this.fileName = ''});

  factory PresignedUpload.fromJson(JsonMap json) => PresignedUpload(
        url: asString(json['url']),
        key: asString(json['key']),
        method: asString(json['method'], 'PUT'),
        headers: asMap(json['headers']).map((key, value) => MapEntry(key, value.toString())),
        fileName: asString(json['fileName']),
      );

  final String url;
  final String key;
  final String method;
  final Map<String, String> headers;
  final String fileName;
}

/// A file uploaded by the app: its storage key plus display data.
class UploadedFile {
  const UploadedFile({required this.key, required this.name, required this.contentType});

  final String key;
  final String name;
  final String contentType;

  JsonMap toJson() => {'key': key, 'name': name, 'contentType': contentType};
}
