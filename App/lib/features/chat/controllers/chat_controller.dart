import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/flows/job_checkout.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_response.dart';
import '../../../core/services/link_service.dart';
import '../../../core/services/photo_picker.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/validators.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/chat_models.dart';
import '../../../data/models/quotation_model.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../data/repositories/job_repository.dart';
import '../../../data/repositories/upload_repository.dart';
import '../../../core/l10n/l10n.dart';

/// One conversation.
///
/// Arguments (`Get.arguments` Map):
/// - `conversationId` (String, required)
/// - `title` (String?, optional): header text until the conversation loads.
class ChatController extends GetxController {
  final ChatRepository _chat = Get.find<ChatRepository>();
  final UploadRepository _uploads = Get.find<UploadRepository>();
  final JobRepository _jobs = Get.find<JobRepository>();
  final SocketService _socket = Get.find<SocketService>();
  final SessionService _session = Get.find<SessionService>();
  final LinkService _links = Get.find<LinkService>();
  final PhotoPicker _picker = Get.find<PhotoPicker>();

  late final String conversationId;
  final RxString fallbackTitle = ''.obs;
  final Rxn<ConversationModel> conversation = Rxn<ConversationModel>();

  /// Newest first (rendered in a reversed list).
  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final ViewState state = ViewState();
  final RxBool isLoadingOlder = false.obs;
  final RxBool hasMore = false.obs;

  final TextEditingController textController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final RxBool canSend = false.obs;
  final RxBool isSending = false.obs;
  final RxBool isUploading = false.obs;
  final RxBool otherIsTyping = false.obs;

  /// Quotation currently being accepted / declined / withdrawn.
  final RxnString busyQuotationId = RxnString();

  // Quotation form (technicians).
  final GlobalKey<FormState> quoteFormKey = GlobalKey<FormState>();
  final TextEditingController quoteTitle = TextEditingController();
  final TextEditingController quoteDescription = TextEditingController();
  final TextEditingController quoteHours = TextEditingController();
  final TextEditingController quoteRate = TextEditingController();
  final TextEditingController quoteParts = TextEditingController();
  final TextEditingController quoteMaterial = TextEditingController();
  final RxInt quoteVat = 21.obs;
  final Rx<QuotationDraft> quoteDraft = const QuotationDraft(
    laborHours: 0,
    hourlyRate: 0,
    vatRate: 21,
  ).obs;
  final RxBool isSendingQuote = false.obs;

  final List<StreamSubscription<JsonMap>> _subscriptions = [];
  Timer? _typingStop;
  Timer? _otherTypingTimeout;
  bool _iAmTyping = false;

  String? get myId => _session.currentUser.value?.id;
  bool get isTechnician => _session.isTechnician;
  bool get isCustomer => _session.isCustomer;
  bool isMine(MessageModel message) => message.senderId == myId;

  String get headerTitle =>
      conversation.value?.counterpart.name ?? fallbackTitle.value;

  @override
  void onInit() {
    super.onInit();
    final args = asMap(Get.arguments);
    conversationId = asString(args['conversationId']);
    fallbackTitle.value = asString(args['title']);
    textController.addListener(_onTextChanged);
    scrollController.addListener(_onScroll);
    for (final field in [quoteHours, quoteRate, quoteParts, quoteMaterial]) {
      field.addListener(_updateDraft);
    }

    _socket.joinConversation(conversationId);
    _subscriptions.addAll([
      _socket.onMessageNew.listen(_onMessageNew),
      _socket.onMessageRead.listen(_onMessageRead),
      _socket.onQuotationUpdated.listen(_onQuotationUpdated),
      _socket.onTyping.listen(_onTyping),
    ]);
    _loadConversation();
    load();
  }

  // ---------------------------------------------------------------------------
  // Loading

  Future<void> _loadConversation() async {
    try {
      conversation.value = await _chat.conversation(conversationId);
    } on ApiException {
      // Header falls back to the title argument.
    }
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    final page = await _chat.messages(conversationId);
    messages.assignAll(page.items);
    hasMore.value = page.hasMore;
    _markRead();
    return false;
  }, silent: refresh);

  void _onScroll() {
    if (!scrollController.hasClients) return;
    final position = scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) loadOlder();
  }

  Future<void> loadOlder() async {
    if (!hasMore.value ||
        isLoadingOlder.value ||
        messages.isEmpty ||
        !state.isSuccess) {
      return;
    }
    isLoadingOlder.value = true;
    try {
      final page = await _chat.messages(
        conversationId,
        before: messages.last.id,
      );
      final known = messages.map((message) => message.id).toSet();
      messages.addAll(
        page.items.where((message) => !known.contains(message.id)),
      );
      hasMore.value = page.hasMore;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isLoadingOlder.value = false;
    }
  }

  /// Reloads the latest page and replaces known messages (quotation status after an action).
  Future<void> _syncLatest() async {
    try {
      final page = await _chat.messages(conversationId);
      for (final fresh in page.items) {
        final index = messages.indexWhere((message) => message.id == fresh.id);
        if (index != -1) messages[index] = fresh;
      }
    } on ApiException {
      // Socket updates usually arrive anyway.
    }
  }

  Future<void> _markRead() async {
    try {
      await _chat.markRead(conversationId);
    } on ApiException {
      // Not critical.
    }
  }

  // ---------------------------------------------------------------------------
  // Real-time

  void _insert(MessageModel message) {
    if (messages.any((existing) => existing.id == message.id)) return;
    messages.insert(0, message);
    if (state.isEmpty) state.succeed();
  }

  void _onMessageNew(JsonMap payload) {
    if (asString(payload['conversationId']) != conversationId) return;
    final json = asMapOrNull(payload['message']);
    if (json == null) return;
    final message = MessageModel.fromJson(json);
    final isNew = !messages.any((existing) => existing.id == message.id);
    _insert(message);
    if (isNew && !isMine(message)) {
      otherIsTyping.value = false;
      _markRead();
    }
  }

  void _onMessageRead(JsonMap payload) {
    if (asString(payload['conversationId']) != conversationId) return;
    final readerSide = asString(payload['side']);
    for (var i = 0; i < messages.length; i++) {
      final message = messages[i];
      if (!message.isRead &&
          message.sender != readerSide &&
          message.sender != 'system') {
        messages[i] = message.copyWith(isRead: true);
      }
    }
  }

  void _onQuotationUpdated(JsonMap payload) {
    final json = asMapOrNull(payload['quotation']);
    if (json == null) return;
    _replaceQuotation(QuotationModel.fromJson(json));
  }

  void _replaceQuotation(QuotationModel quotation) {
    final index = messages.indexWhere(
      (message) => message.quotation?.id == quotation.id,
    );
    if (index != -1) {
      messages[index] = messages[index].copyWith(quotation: quotation);
    }
  }

  void _onTyping(JsonMap payload) {
    if (asString(payload['conversationId']) != conversationId) return;
    if (asString(payload['userId']) == myId) return;
    final typing = asBool(payload['isTyping']);
    otherIsTyping.value = typing;
    _otherTypingTimeout?.cancel();
    if (typing) {
      _otherTypingTimeout = Timer(
        const Duration(seconds: 6),
        () => otherIsTyping.value = false,
      );
    }
  }

  void _onTextChanged() {
    final hasText = textController.text.trim().isNotEmpty;
    canSend.value = hasText;
    if (!hasText) {
      _stopTyping();
      return;
    }
    if (!_iAmTyping) {
      _iAmTyping = true;
      _socket.sendTyping(conversationId, isTyping: true);
    }
    _typingStop?.cancel();
    _typingStop = Timer(const Duration(seconds: 2), _stopTyping);
  }

  void _stopTyping() {
    _typingStop?.cancel();
    if (!_iAmTyping) return;
    _iAmTyping = false;
    _socket.sendTyping(conversationId, isTyping: false);
  }

  // ---------------------------------------------------------------------------
  // Sending

  Future<void> sendText() async {
    final text = textController.text.trim();
    if (text.isEmpty || isSending.value) return;
    isSending.value = true;
    try {
      final message = await _chat.send(conversationId, text: text);
      textController.clear();
      _stopTyping();
      _insert(message);
      _scrollToBottom();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isSending.value = false;
    }
  }

  Future<void> sendPhoto({bool fromCamera = false}) async {
    if (isUploading.value) return;
    final file = await _picker.pick(fromCamera: fromCamera);
    if (file == null) return;
    isUploading.value = true;
    try {
      final uploaded = await _uploads.upload(
        purpose: UploadPurpose.chatAttachment,
        bytes: await file.readAsBytes(),
        fileName: file.name,
      );
      final message = await _chat.send(conversationId, attachments: [uploaded]);
      _insert(message);
      _scrollToBottom();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isUploading.value = false;
    }
  }

  void _scrollToBottom() {
    if (!scrollController.hasClients) return;
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  Future<void> openAttachment(MessageAttachment attachment) async {
    final url = attachment.url;
    if (url == null || url.isEmpty || !await _links.openUrl(url)) {
      Helpers.showError(l10n.chatFileCannotOpen);
    }
  }

  // ---------------------------------------------------------------------------
  // Quotation actions

  bool canDecide(MessageModel message) =>
      isCustomer && !isMine(message) && (message.quotation?.isOpen ?? false);

  bool canWithdraw(MessageModel message) =>
      isTechnician && isMine(message) && (message.quotation?.isOpen ?? false);

  Future<void> acceptAndPay(QuotationModel quotation) async {
    if (busyQuotationId.value != null) return;
    busyQuotationId.value = quotation.id;
    try {
      final result = await Get.find<JobCheckout>().acceptAndPay(quotation.id);
      final payment = result.payment;
      if (payment.isCompleted && !result.isConfirmed) {
        Helpers.showInfo(l10n.chatPaymentConfirming);
      } else if (payment.isCompleted) {
        Helpers.showSuccess(l10n.chatPaymentBooked);
      } else if (payment.isCancelled) {
        Helpers.showInfo(l10n.chatQuotationAcceptedPayLater);
      } else {
        Helpers.showError(payment.message ?? l10n.chatPaymentFailed);
      }
      await _syncLatest();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      busyQuotationId.value = null;
    }
  }

  Future<void> decline(QuotationModel quotation) async {
    if (busyQuotationId.value != null) return;
    final confirmed = await showConfirmDialog(
      title: l10n.chatDeclineTitle,
      message: l10n.chatDeclineMessage(quotation.title),
      confirmLabel: l10n.chatDecline,
      destructive: true,
    );
    if (!confirmed) return;
    busyQuotationId.value = quotation.id;
    try {
      await _jobs.declineQuotation(quotation.id);
      Helpers.showSuccess(l10n.chatQuotationDeclined);
      await _syncLatest();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      busyQuotationId.value = null;
    }
  }

  Future<void> withdraw(QuotationModel quotation) async {
    if (busyQuotationId.value != null) return;
    final confirmed = await showConfirmDialog(
      title: l10n.chatWithdrawTitle,
      message: l10n.chatWithdrawMessage(quotation.title),
      confirmLabel: l10n.chatWithdraw,
      destructive: true,
    );
    if (!confirmed) return;
    busyQuotationId.value = quotation.id;
    try {
      _replaceQuotation(await _chat.withdrawQuotation(quotation.id));
      Helpers.showSuccess(l10n.chatQuotationWithdrawn);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      busyQuotationId.value = null;
    }
  }

  // ---------------------------------------------------------------------------
  // Quotation form

  void resetQuoteForm() {
    for (final field in [
      quoteTitle,
      quoteDescription,
      quoteHours,
      quoteRate,
      quoteParts,
      quoteMaterial,
    ]) {
      field.clear();
    }
    quoteVat.value = 21;
    _updateDraft();
  }

  void setVat(int rate) {
    quoteVat.value = rate;
    _updateDraft();
  }

  void _updateDraft() {
    quoteDraft.value = QuotationDraft(
      title: quoteTitle.text.trim(),
      description: quoteDescription.text.trim(),
      laborHours: Validators.parseNumber(quoteHours.text) ?? 0,
      hourlyRate: Validators.parseNumber(quoteRate.text) ?? 0,
      partsPrice: Validators.parseNumber(quoteParts.text) ?? 0,
      materialCost: Validators.parseNumber(quoteMaterial.text) ?? 0,
      vatRate: quoteVat.value,
    );
  }

  String? validateTitle(String? value) =>
      (value == null || value.trim().isEmpty) ? l10n.chatTitleRequired : null;
  String? validateHours(String? value) => _validateNumber(
    value,
    min: 0.25,
    requiredMessage: l10n.chatHoursRequired,
    minMessage: l10n.chatHoursMin,
  );
  String? validateRate(String? value) => _validateNumber(
    value,
    requiredMessage: l10n.chatRateRequired,
    minMessage: l10n.chatRateMin,
  );
  String? validateOptionalAmount(String? value) =>
      _validateNumber(value, minMessage: l10n.chatAmountMin);

  /// Number field check; [requiredMessage] null means the field is optional.
  String? _validateNumber(
    String? value, {
    double min = 0,
    String? requiredMessage,
    required String minMessage,
  }) {
    if ((value ?? '').trim().isEmpty) return requiredMessage;
    final parsed = Validators.parseNumber(value);
    if (parsed == null) return l10n.chatEnterNumber;
    if (parsed < min) return minMessage;
    return null;
  }

  Future<void> submitQuotation() async {
    if (isSendingQuote.value) return;
    if (!(quoteFormKey.currentState?.validate() ?? false)) return;
    _updateDraft();
    isSendingQuote.value = true;
    try {
      final message = await _chat.sendQuotation(
        conversationId,
        quoteDraft.value,
      );
      _insert(message);
      Get.back<void>();
      Helpers.showSuccess(l10n.chatQuotationSent);
      _scrollToBottom();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isSendingQuote.value = false;
    }
  }

  @override
  void onClose() {
    _stopTyping();
    _otherTypingTimeout?.cancel();
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _socket.leaveConversation(conversationId);
    for (final field in [
      textController,
      quoteTitle,
      quoteDescription,
      quoteHours,
      quoteRate,
      quoteParts,
      quoteMaterial,
    ]) {
      field.dispose();
    }
    scrollController.dispose();
    super.onClose();
  }
}
