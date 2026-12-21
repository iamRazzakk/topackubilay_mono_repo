import '../../core/network/api_response.dart';

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    this.body,
    this.data = const {},
    this.isRead = false,
    this.createdAt,
  });

  factory NotificationModel.fromJson(JsonMap json) => NotificationModel(
        id: asString(json['id']),
        type: asString(json['type']),
        title: asString(json['title']),
        body: asStringOrNull(json['body']),
        data: asMap(json['data']),
        isRead: asBool(json['isRead']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final String type;
  final String title;
  final String? body;
  final JsonMap data;
  final bool isRead;
  final DateTime? createdAt;

  String? get jobId => asStringOrNull(data['jobId']);
  String? get conversationId => asStringOrNull(data['conversationId']);

  NotificationModel markedRead() =>
      NotificationModel(id: id, type: type, title: title, body: body, data: data, isRead: true, createdAt: createdAt);
}

/// `GET /notifications`: a page plus the unread total.
class NotificationsPage {
  const NotificationsPage({required this.page, required this.unreadCount});

  factory NotificationsPage.fromJson(JsonMap json) =>
      NotificationsPage(page: Paginated.fromJson(json, NotificationModel.fromJson), unreadCount: asInt(json['unreadCount']));

  final Paginated<NotificationModel> page;
  final int unreadCount;
}
