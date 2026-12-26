import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/chat_models.dart';
import '../models/presigned_upload_model.dart';
import '../models/quotation_model.dart';

class ChatRepository {
  ChatRepository(this._api);

  final ApiClient _api;

  Future<Paginated<ConversationModel>> conversations({int page = 1}) => _api.get(
        ApiEndpoints.conversations,
        query: {'page': page, 'limit': 20},
        map: Mappers.page(ConversationModel.fromJson),
      );

  Future<ConversationModel> conversation(String id) =>
      _api.get(ApiEndpoints.conversation(id), map: Mappers.object(ConversationModel.fromJson));

  /// Opens (or reuses) a conversation. Customer passes provider; provider passes customer.
  Future<ConversationModel> start({String? customerId, String? providerType, String? providerId, String? assetId}) => _api.post(
        ApiEndpoints.conversations,
        body: {'customerId': ?customerId, 'providerType': ?providerType, 'providerId': ?providerId, 'assetId': ?assetId},
        map: Mappers.object(ConversationModel.fromJson),
      );

  /// Newest first; pass [before] (a message id) for older ones.
  ///
  /// The API sends each page oldest → newest; it is reversed here because the
  /// chat renders a reversed list (index 0 = newest, at the bottom).
  Future<CursorPage<MessageModel>> messages(String conversationId, {String? before, int limit = 30}) async {
    final page = await _api.get(
      ApiEndpoints.conversationMessages(conversationId),
      query: {'before': before, 'limit': limit},
      map: Mappers.cursor(MessageModel.fromJson),
    );
    return CursorPage(items: page.items.reversed.toList(), nextCursor: page.nextCursor);
  }

  Future<MessageModel> send(String conversationId, {String? text, List<UploadedFile> attachments = const []}) => _api.post(
        ApiEndpoints.conversationMessages(conversationId),
        body: {
          if (text != null && text.trim().isNotEmpty) 'text': text.trim(),
          if (attachments.isNotEmpty) 'attachments': attachments.map((file) => file.toJson()).toList(),
        },
        map: Mappers.object(MessageModel.fromJson),
      );

  Future<void> markRead(String conversationId) => _api.post(ApiEndpoints.conversationRead(conversationId), map: Mappers.none);

  /// Provider sends a Devis in the conversation; returns the message carrying it.
  Future<MessageModel> sendQuotation(String conversationId, QuotationDraft draft) => _api.post(
        ApiEndpoints.conversationQuotations(conversationId),
        body: draft.toJson(),
        map: (data) {
          final map = asMap(data);
          return map.containsKey('quotation') && map.containsKey('conversationId')
              ? MessageModel.fromJson(map)
              : MessageModel.fromJson(asMap(map['message']));
        },
      );

  Future<QuotationModel> withdrawQuotation(String id) =>
      _api.post(ApiEndpoints.quotationWithdraw(id), map: Mappers.object(QuotationModel.fromJson));

  Future<Paginated<QuotationModel>> quotations({int page = 1, String? status}) => _api.get(
        ApiEndpoints.quotations,
        query: {'page': page, 'limit': 10, 'status': status},
        map: Mappers.page(QuotationModel.fromJson),
      );
}
