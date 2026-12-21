import '../../core/network/api_response.dart';
import 'common_models.dart';
import 'quotation_model.dart';

class ConversationModel {
  const ConversationModel({
    required this.id,
    required this.title,
    required this.counterpart,
    this.category,
    this.assetId,
    this.lastMessageText,
    this.lastMessageAt,
    this.unreadCount = 0,
    this.updatedAt,
  });

  factory ConversationModel.fromJson(JsonMap json) {
    final last = asMapOrNull(json['lastMessage']);
    return ConversationModel(
      id: asString(json['id']),
      title: asString(json['title']),
      counterpart: PartyRef.fromJson(json['counterpart']),
      category: asStringOrNull(json['category']),
      assetId: asStringOrNull(json['assetId']),
      lastMessageText: asStringOrNull(last?['text']),
      lastMessageAt: asDate(last?['createdAt']),
      unreadCount: asInt(json['unreadCount']),
      updatedAt: asDate(json['updatedAt']),
    );
  }

  final String id;
  final String title;
  final PartyRef counterpart;
  final String? category;
  final String? assetId;
  final String? lastMessageText;
  final DateTime? lastMessageAt;
  final int unreadCount;
  final DateTime? updatedAt;

  ConversationModel copyWith({String? lastMessageText, DateTime? lastMessageAt, int? unreadCount}) => ConversationModel(
        id: id,
        title: title,
        counterpart: counterpart,
        category: category,
        assetId: assetId,
        lastMessageText: lastMessageText ?? this.lastMessageText,
        lastMessageAt: lastMessageAt ?? this.lastMessageAt,
        unreadCount: unreadCount ?? this.unreadCount,
        updatedAt: lastMessageAt ?? updatedAt,
      );
}

class MessageAttachment {
  const MessageAttachment({required this.key, this.url, this.name, this.contentType});

  factory MessageAttachment.fromJson(JsonMap json) => MessageAttachment(
        key: asString(json['key']),
        url: asStringOrNull(json['url']),
        name: asStringOrNull(json['name']),
        contentType: asStringOrNull(json['contentType']),
      );

  final String key;
  final String? url;
  final String? name;
  final String? contentType;

  bool get isImage => (contentType ?? '').startsWith('image/');
}

class MessageModel {
  const MessageModel({
    required this.id,
    required this.conversationId,
    required this.sender,
    required this.senderId,
    this.senderName,
    this.text,
    this.quotation,
    this.attachments = const [],
    this.isRead = false,
    this.createdAt,
  });

  factory MessageModel.fromJson(JsonMap json) => MessageModel(
        id: asString(json['id']),
        conversationId: asString(json['conversationId']),
        sender: asString(json['sender']),
        senderId: asString(json['senderId']),
        senderName: asStringOrNull(json['senderName']),
        text: asStringOrNull(json['text']),
        quotation: asMapOrNull(json['quotation']) == null ? null : QuotationModel.fromJson(asMap(json['quotation'])),
        attachments: asMapList(json['attachments']).map(MessageAttachment.fromJson).toList(),
        isRead: asBool(json['isRead']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final String conversationId;

  /// customer / provider / system
  final String sender;
  final String senderId;
  final String? senderName;
  final String? text;
  final QuotationModel? quotation;
  final List<MessageAttachment> attachments;
  final bool isRead;
  final DateTime? createdAt;

  bool isMine(String userId) => senderId == userId;

  MessageModel copyWith({QuotationModel? quotation, bool? isRead}) => MessageModel(
        id: id,
        conversationId: conversationId,
        sender: sender,
        senderId: senderId,
        senderName: senderName,
        text: text,
        quotation: quotation ?? this.quotation,
        attachments: attachments,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt,
      );
}
