import 'dart:async';
import 'package:topackubilay/data/models/job_model.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';
import 'package:topackubilay/data/models/quotation_model.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/chat/controllers/chat_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

class MockPhotoPicker extends Mock implements PhotoPicker {}

const _cid = '6b1d088757e4163d36abd1a4';
const _customerId = '6b1d088557e4163d36abd198';
const _technicianId = '6b1d088657e4163d36abd199';
const _quotationId = '6b1d088757e4163d36abd1a9';
const _quotationMessageId = '6b1d088757e4163d36abd1aa';

/// Lets GetX start a mocked [GetxService].
T _service<T extends GetLifeCycleBase>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  return mock;
}

CursorPage<MessageModel> _messagesFixture() => CursorPage.fromJson(loadFixtureMap('messages_page'), MessageModel.fromJson);

MessageModel _message(String id, {String senderId = _technicianId, String text = 'hi', bool isRead = false}) => MessageModel.fromJson({
      'id': id,
      'conversationId': _cid,
      'sender': senderId == _customerId ? 'customer' : 'provider',
      'senderId': senderId,
      'text': text,
      'isRead': isRead,
    });

Map<String, dynamic> _quotationJson(String status) =>
    {...(loadFixtureMap('message_with_quotation')['quotation'] as Map).cast<String, dynamic>(), 'status': status};

void main() {
  late MockChatRepository chat;
  late MockJobRepository jobs;
  late MockUploadRepository uploads;
  late MockSocketService socket;
  late MockLinkService links;
  late MockPhotoPicker picker;
  late MockJobCheckout checkout;
  late StreamController<JsonMap> messageNew;
  late StreamController<JsonMap> messageRead;
  late StreamController<JsonMap> quotationUpdated;
  late StreamController<JsonMap> typing;

  setUpAll(() {
    registerFallbacks();
    registerFallbackValue(const QuotationDraft(laborHours: 0, hourlyRate: 0, vatRate: 21));
  });

  setUp(() {
    Get.testMode = true;
    chat = MockChatRepository();
    jobs = MockJobRepository();
    uploads = MockUploadRepository();
    socket = _service(MockSocketService());
    links = _service(MockLinkService());
    picker = MockPhotoPicker();
    checkout = MockJobCheckout();
    messageNew = StreamController<JsonMap>.broadcast();
    messageRead = StreamController<JsonMap>.broadcast();
    quotationUpdated = StreamController<JsonMap>.broadcast();
    typing = StreamController<JsonMap>.broadcast();
    when(() => socket.onMessageNew).thenAnswer((_) => messageNew.stream);
    when(() => socket.onMessageRead).thenAnswer((_) => messageRead.stream);
    when(() => socket.onQuotationUpdated).thenAnswer((_) => quotationUpdated.stream);
    when(() => socket.onTyping).thenAnswer((_) => typing.stream);
    when(() => chat.conversation(_cid)).thenAnswer((_) async => ConversationModel.fromJson(loadFixtureMap('conversation')));
    when(() => chat.messages(_cid, before: any(named: 'before'))).thenAnswer((_) async => _messagesFixture());
    when(() => chat.markRead(_cid)).thenAnswer((_) async {});
    Get.put<ChatRepository>(chat);
    Get.put<JobRepository>(jobs);
    Get.put<UploadRepository>(uploads);
    Get.put<SocketService>(socket);
    Get.put<LinkService>(links);
    Get.put<PhotoPicker>(picker);
    Get.put<JobCheckout>(checkout);
  });

  tearDown(() async {
    for (final controller in [messageNew, messageRead, quotationUpdated, typing]) {
      await controller.close();
    }
    Get.reset();
  });

  /// Opens the chat route with arguments, then creates the controller.
  Future<ChatController> openChat(WidgetTester tester, {String session = 'auth_session_customer'}) async {
    Get.put<SessionService>(_service(fakeSession(user: userFromSession(session))));
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.toNamed(Routes.CHAT_CONVERSATION, arguments: {'conversationId': _cid, 'title': 'Fallback title'});
    await pumpTransitions(tester);
    final controller = Get.put(ChatController());
    await tester.pump();
    return controller;
  }

  /// Closes the controller (cancels typing timers) and lets snackbars finish.
  Future<void> finish(WidgetTester tester) async {
    Get.delete<ChatController>();
    await settleSnackbars(tester);
  }

  group('load', () {
    testWidgets('reads args, joins the room, loads conversation and messages, marks read', (tester) async {
      final controller = await openChat(tester);

      expect(controller.conversationId, _cid);
      expect(controller.fallbackTitle.value, 'Fallback title');
      expect(controller.state.status.value, ViewStatus.success);
      expect(controller.messages.map((m) => m.id), _messagesFixture().items.map((m) => m.id));
      expect(controller.hasMore.value, isFalse);
      expect(controller.headerTitle, 'Claire Customer');
      verify(() => socket.joinConversation(_cid)).called(1);
      verify(() => chat.markRead(_cid)).called(1);
      await finish(tester);
    });

    testWidgets('header falls back to the title argument when the conversation fails', (tester) async {
      when(() => chat.conversation(_cid)).thenThrow(const ApiException('Not found', statusCode: 404));

      final controller = await openChat(tester);

      expect(controller.conversation.value, isNull);
      expect(controller.headerTitle, 'Fallback title');
      await finish(tester);
    });

    testWidgets('ApiException → error state with the message', (tester) async {
      when(() => chat.messages(_cid, before: any(named: 'before'))).thenThrow(const ApiException('Forbidden', statusCode: 403));

      final controller = await openChat(tester);

      expect(controller.state.status.value, ViewStatus.error);
      expect(controller.state.errorMessage.value, 'Forbidden');
      verifyNever(() => chat.markRead(any()));
      await finish(tester);
    });

    testWidgets('markRead failure is ignored', (tester) async {
      when(() => chat.markRead(_cid)).thenThrow(const ApiException('nope'));

      final controller = await openChat(tester);

      expect(controller.state.status.value, ViewStatus.success);
      await finish(tester);
    });

    testWidgets('onClose leaves the room', (tester) async {
      await openChat(tester);
      Get.delete<ChatController>();
      verify(() => socket.leaveConversation(_cid)).called(1);
      await settleSnackbars(tester);
    });
  });

  group('older messages', () {
    testWidgets('loads older with the before cursor, skips duplicates, updates hasMore', (tester) async {
      when(() => chat.messages(_cid, before: any(named: 'before'))).thenAnswer((invocation) async {
        final before = invocation.namedArguments[#before] as String?;
        if (before == null) return CursorPage(items: [_message('m3'), _message('m2')], nextCursor: 'm2');
        return CursorPage(items: [_message('m2'), _message('m1')]);
      });
      final controller = await openChat(tester);
      expect(controller.hasMore.value, isTrue);

      await controller.loadOlder();

      verify(() => chat.messages(_cid, before: 'm2')).called(1);
      expect(controller.messages.map((m) => m.id), ['m3', 'm2', 'm1']);
      expect(controller.hasMore.value, isFalse);

      // No more pages → no request.
      clearInteractions(chat);
      await controller.loadOlder();
      verifyNever(() => chat.messages(any(), before: any(named: 'before')));
      await finish(tester);
    });

    testWidgets('older page error → snackbar, messages kept', (tester) async {
      when(() => chat.messages(_cid, before: null)).thenAnswer((_) async => CursorPage(items: [_message('m3')], nextCursor: 'm3'));
      when(() => chat.messages(_cid, before: 'm3')).thenThrow(const ApiException('Older failed'));
      final controller = await openChat(tester);

      await controller.loadOlder();
      await tester.pump();

      expect(find.text('Older failed'), findsOneWidget);
      expect(controller.messages, hasLength(1));
      expect(controller.isLoadingOlder.value, isFalse);
      await finish(tester);
    });
  });

  group('send text', () {
    testWidgets('sends trimmed text, inserts the message on top, clears input and stops typing', (tester) async {
      final sent = _message('m-sent', senderId: _customerId, text: 'Hello there');
      when(() => chat.send(_cid, text: 'Hello there')).thenAnswer((_) async => sent);
      final controller = await openChat(tester);

      controller.textController.text = '  Hello there ';
      expect(controller.canSend.value, isTrue);
      await controller.sendText();

      verify(() => chat.send(_cid, text: 'Hello there')).called(1);
      expect(controller.messages.first.id, 'm-sent');
      expect(controller.textController.text, isEmpty);
      expect(controller.canSend.value, isFalse);
      verifyInOrder([
        () => socket.sendTyping(_cid, isTyping: true),
        () => socket.sendTyping(_cid, isTyping: false),
      ]);
      await finish(tester);
    });

    testWidgets('blank text is not sent', (tester) async {
      final controller = await openChat(tester);

      controller.textController.text = '   ';
      await controller.sendText();

      verifyNever(() => chat.send(any(), text: any(named: 'text')));
      await finish(tester);
    });

    testWidgets('send error → snackbar, text kept', (tester) async {
      when(() => chat.send(_cid, text: 'Hi')).thenThrow(const ApiException('Conversation closed'));
      final controller = await openChat(tester);

      controller.textController.text = 'Hi';
      await controller.sendText();
      await tester.pump();

      expect(find.text('Conversation closed'), findsOneWidget);
      expect(controller.textController.text, 'Hi');
      expect(controller.isSending.value, isFalse);
      await finish(tester);
    });

    testWidgets('sendPhoto uploads the picked file and sends it as an attachment', (tester) async {
      final file = XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'photo.jpg', path: '/tmp/photo.jpg');
      const uploaded = UploadedFile(key: 'k1', name: 'photo.jpg', contentType: 'image/jpeg');
      when(() => picker.pick(fromCamera: true)).thenAnswer((_) async => file);
      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenAnswer((_) async => uploaded);
      when(() => chat.send(_cid, attachments: [uploaded])).thenAnswer((_) async => _message('m-photo', senderId: _customerId));
      final controller = await openChat(tester);

      await controller.sendPhoto(fromCamera: true);

      verify(() => uploads.upload(purpose: UploadPurpose.chatAttachment, bytes: [1, 2, 3], fileName: 'photo.jpg')).called(1);
      verify(() => chat.send(_cid, attachments: [uploaded])).called(1);
      expect(controller.messages.first.id, 'm-photo');
      expect(controller.isUploading.value, isFalse);
      await finish(tester);
    });

    testWidgets('sendPhoto cancelled → nothing uploaded', (tester) async {
      when(() => picker.pick(fromCamera: false)).thenAnswer((_) async => null);
      final controller = await openChat(tester);

      await controller.sendPhoto();

      verifyZeroInteractions(uploads);
      await finish(tester);
    });

    testWidgets('openAttachment that cannot be opened → error snackbar', (tester) async {
      when(() => links.openUrl(any())).thenAnswer((_) async => false);
      final controller = await openChat(tester);

      await controller.openAttachment(const MessageAttachment(key: 'k', url: 'https://x/y.pdf'));
      await controller.openAttachment(const MessageAttachment(key: 'k'));
      await tester.pump();

      verify(() => links.openUrl('https://x/y.pdf')).called(1);
      expect(find.text('This file cannot be opened.'), findsWidgets);
      await finish(tester);
    });
  });

  group('socket', () {
    testWidgets('message:new inserts new messages on top, dedupes, marks read, ignores other conversations', (tester) async {
      final controller = await openChat(tester);
      clearInteractions(chat);
      final count = controller.messages.length;

      // Duplicate of a loaded message.
      messageNew.add({'conversationId': _cid, 'message': loadFixtureMap('message_with_quotation')});
      await tester.pump();
      expect(controller.messages, hasLength(count));
      verifyNever(() => chat.markRead(any()));

      // Other conversation.
      messageNew.add({
        'conversationId': 'other',
        'message': {'id': 'x1', 'conversationId': 'other', 'senderId': _technicianId},
      });
      await tester.pump();
      expect(controller.messages, hasLength(count));

      // New message from the technician.
      final json = {'id': 'm-new', 'conversationId': _cid, 'sender': 'provider', 'senderId': _technicianId, 'text': 'New'};
      controller.otherIsTyping.value = true;
      messageNew.add({'conversationId': _cid, 'message': json});
      await tester.pump();
      expect(controller.messages.first.id, 'm-new');
      expect(controller.messages, hasLength(count + 1));
      expect(controller.otherIsTyping.value, isFalse);
      verify(() => chat.markRead(_cid)).called(1);

      // Same message again (e.g. echoed) → no duplicate.
      messageNew.add({'conversationId': _cid, 'message': json});
      await tester.pump();
      expect(controller.messages, hasLength(count + 1));

      // My own message is inserted without marking read.
      messageNew.add({
        'conversationId': _cid,
        'message': {'id': 'm-mine', 'conversationId': _cid, 'sender': 'customer', 'senderId': _customerId, 'text': 'Me'},
      });
      await tester.pump();
      expect(controller.messages.first.id, 'm-mine');
      verifyNever(() => chat.markRead(any()));
      await finish(tester);
    });

    testWidgets('message:read marks the other side\'s messages read', (tester) async {
      final controller = await openChat(tester);

      // The technician (provider) read: customer messages become read.
      messageRead.add({'conversationId': _cid, 'side': 'provider'});
      await tester.pump();

      for (final message in controller.messages) {
        expect(message.isRead, message.sender == 'customer', reason: message.id);
      }

      messageRead.add({'conversationId': 'other', 'side': 'customer'});
      await tester.pump();
      expect(controller.messages.where((m) => m.isRead), hasLength(1));
      await finish(tester);
    });

    testWidgets('quotation:updated replaces the quotation in its message', (tester) async {
      final controller = await openChat(tester);

      quotationUpdated.add({'quotation': _quotationJson('accepted')});
      await tester.pump();

      final message = controller.messages.firstWhere((m) => m.id == _quotationMessageId);
      expect(message.quotation!.status, 'accepted');
      await finish(tester);
    });

    testWidgets('typing from the other side shows and times out; my own echo is ignored', (tester) async {
      final controller = await openChat(tester);

      typing.add({'conversationId': _cid, 'userId': _customerId, 'isTyping': true});
      await tester.pump();
      expect(controller.otherIsTyping.value, isFalse);

      typing.add({'conversationId': _cid, 'userId': _technicianId, 'isTyping': true});
      await tester.pump();
      expect(controller.otherIsTyping.value, isTrue);

      await tester.pump(const Duration(seconds: 6));
      expect(controller.otherIsTyping.value, isFalse);

      typing.add({'conversationId': _cid, 'userId': _technicianId, 'isTyping': true});
      await tester.pump();
      typing.add({'conversationId': _cid, 'userId': _technicianId, 'isTyping': false});
      await tester.pump();
      expect(controller.otherIsTyping.value, isFalse);
      await finish(tester);
    });

    testWidgets('my typing: start once, stop after 2s idle', (tester) async {
      final controller = await openChat(tester);

      controller.textController.text = 'H';
      controller.textController.text = 'He';
      verify(() => socket.sendTyping(_cid, isTyping: true)).called(1);

      await tester.pump(const Duration(seconds: 2));
      verify(() => socket.sendTyping(_cid, isTyping: false)).called(1);

      controller.textController.text = 'Hel';
      controller.textController.clear();
      verifyInOrder([
        () => socket.sendTyping(_cid, isTyping: true),
        () => socket.sendTyping(_cid, isTyping: false),
      ]);
      await finish(tester);
    });
  });

  group('roles', () {
    testWidgets('customer can decide on an open quotation from the technician, not withdraw', (tester) async {
      final controller = await openChat(tester);
      final quote = controller.messages.firstWhere((m) => m.id == _quotationMessageId);

      expect(controller.isCustomer, isTrue);
      expect(controller.isMine(quote), isFalse);
      expect(controller.canDecide(quote), isTrue);
      expect(controller.canWithdraw(quote), isFalse);
      expect(controller.canDecide(quote.copyWith(quotation: QuotationModel.fromJson(_quotationJson('accepted')))), isFalse);
      expect(controller.canDecide(_message('plain')), isFalse);
      await finish(tester);
    });

    testWidgets('technician can withdraw own open quotation, not decide', (tester) async {
      final controller = await openChat(tester, session: 'auth_session_technician_pending');
      final quote = controller.messages.firstWhere((m) => m.id == _quotationMessageId);

      expect(controller.isTechnician, isTrue);
      expect(controller.isMine(quote), isTrue);
      expect(controller.canWithdraw(quote), isTrue);
      expect(controller.canDecide(quote), isFalse);
      expect(controller.canWithdraw(quote.copyWith(quotation: QuotationModel.fromJson(_quotationJson('withdrawn')))), isFalse);
      await finish(tester);
    });

    testWidgets('employee can neither decide nor withdraw', (tester) async {
      final controller = await openChat(tester, session: 'auth_session_employee');
      final quote = controller.messages.firstWhere((m) => m.id == _quotationMessageId);

      expect(controller.isCustomer, isFalse);
      expect(controller.isTechnician, isFalse);
      expect(controller.canDecide(quote), isFalse);
      expect(controller.canWithdraw(quote), isFalse);
      await finish(tester);
    });
  });

  group('accept and pay', () {
    QuotationModel quotation() => QuotationModel.fromJson(_quotationJson('sent'));

    Future<void> runAccept(WidgetTester tester, PaymentResult payment, String expectedText, {JobModel? job}) async {
      final serverJob = job ?? (payment.isCompleted ? JobModel.fromJson(loadFixtureMap('job_escrow_funded')) : null);
      when(() => checkout.acceptAndPay(_quotationId)).thenAnswer((_) async => CheckoutResult(job: serverJob, payment: payment));
      final controller = await openChat(tester);
      clearInteractions(chat);

      final future = controller.acceptAndPay(quotation());
      expect(controller.busyQuotationId.value, _quotationId);
      await future;
      await tester.pump();

      verify(() => checkout.acceptAndPay(_quotationId)).called(1);
      verify(() => chat.messages(_cid)).called(1); // re-sync the latest page
      expect(find.text(expectedText), findsOneWidget);
      expect(controller.busyQuotationId.value, isNull);
      await finish(tester);
    }

    testWidgets('payment completed → success', (tester) async {
      await runAccept(tester, const PaymentResult(PaymentOutcome.completed), 'Payment received. Your job is booked.');
    });

    testWidgets('paid but the webhook has not landed yet → processing info', (tester) async {
      await runAccept(
        tester,
        const PaymentResult(PaymentOutcome.completed),
        'Payment received. Stripe is confirming it; your job will update in a moment.',
        job: JobModel.fromJson(loadFixtureMap('job_awaiting_payment')),
      );
    });

    testWidgets('payment cancelled → info', (tester) async {
      await runAccept(
        tester,
        const PaymentResult(PaymentOutcome.cancelled),
        'Quotation accepted. You can finish the payment from your activity.',
      );
    });

    testWidgets('payment failed → error with the reason', (tester) async {
      await runAccept(tester, const PaymentResult(PaymentOutcome.failed, 'Card declined'), 'Card declined');
    });

    testWidgets('payment failed without reason → default error', (tester) async {
      await runAccept(tester, const PaymentResult(PaymentOutcome.failed), 'Payment failed. Try again from your activity.');
    });

    testWidgets('accept ApiException → server message, no re-sync', (tester) async {
      when(() => checkout.acceptAndPay(_quotationId)).thenThrow(const ApiException('Quotation no longer available', statusCode: 409));
      final controller = await openChat(tester);
      clearInteractions(chat);

      await controller.acceptAndPay(quotation());
      await tester.pump();

      expect(find.text('Quotation no longer available'), findsOneWidget);
      verifyNever(() => chat.messages(any()));
      expect(controller.busyQuotationId.value, isNull);
      await finish(tester);
    });

    testWidgets('ignored while another quotation is busy', (tester) async {
      final controller = await openChat(tester);
      controller.busyQuotationId.value = 'other';

      await controller.acceptAndPay(quotation());

      verifyZeroInteractions(checkout);
      await finish(tester);
    });
  });

  group('decline', () {
    QuotationModel quotation() => QuotationModel.fromJson(_quotationJson('sent'));

    testWidgets('confirmed → declineQuotation, success, re-sync', (tester) async {
      when(() => jobs.declineQuotation(_quotationId)).thenAnswer((_) async {});
      final controller = await openChat(tester);
      clearInteractions(chat);

      final future = controller.decline(quotation());
      await pumpTransitions(tester);
      expect(find.text('Decline quotation?'), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, 'Decline'));
      await pumpTransitions(tester);
      await future;
      await tester.pump();

      verify(() => jobs.declineQuotation(_quotationId)).called(1);
      verify(() => chat.messages(_cid)).called(1);
      expect(find.text('Quotation declined.'), findsOneWidget);
      expect(controller.busyQuotationId.value, isNull);
      await finish(tester);
    });

    testWidgets('cancelled dialog → nothing', (tester) async {
      final controller = await openChat(tester);

      final future = controller.decline(quotation());
      await pumpTransitions(tester);
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await pumpTransitions(tester);
      await future;

      verifyNever(() => jobs.declineQuotation(any()));
      await finish(tester);
    });

    testWidgets('decline error → server message', (tester) async {
      when(() => jobs.declineQuotation(_quotationId)).thenThrow(const ApiException('Already accepted', statusCode: 409));
      final controller = await openChat(tester);

      final future = controller.decline(quotation());
      await pumpTransitions(tester);
      await tester.tap(find.widgetWithText(TextButton, 'Decline'));
      await pumpTransitions(tester);
      await future;
      await tester.pump();

      expect(find.text('Already accepted'), findsOneWidget);
      expect(controller.busyQuotationId.value, isNull);
      await finish(tester);
    });
  });

  group('withdraw', () {
    QuotationModel quotation() => QuotationModel.fromJson(_quotationJson('sent'));

    testWidgets('confirmed → withdrawQuotation and the message shows the new status', (tester) async {
      when(() => chat.withdrawQuotation(_quotationId)).thenAnswer((_) async => QuotationModel.fromJson(_quotationJson('withdrawn')));
      final controller = await openChat(tester, session: 'auth_session_technician_pending');

      final future = controller.withdraw(quotation());
      await pumpTransitions(tester);
      expect(find.text('Withdraw quotation?'), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, 'Withdraw'));
      await pumpTransitions(tester);
      await future;
      await tester.pump();

      verify(() => chat.withdrawQuotation(_quotationId)).called(1);
      expect(controller.messages.firstWhere((m) => m.id == _quotationMessageId).quotation!.status, 'withdrawn');
      expect(find.text('Quotation withdrawn.'), findsOneWidget);
      await finish(tester);
    });

    testWidgets('withdraw error → server message, status unchanged', (tester) async {
      when(() => chat.withdrawQuotation(_quotationId)).thenThrow(const ApiException('Already accepted', statusCode: 409));
      final controller = await openChat(tester, session: 'auth_session_technician_pending');

      final future = controller.withdraw(quotation());
      await pumpTransitions(tester);
      await tester.tap(find.widgetWithText(TextButton, 'Withdraw'));
      await pumpTransitions(tester);
      await future;
      await tester.pump();

      expect(find.text('Already accepted'), findsOneWidget);
      expect(controller.messages.firstWhere((m) => m.id == _quotationMessageId).quotation!.status, 'sent');
      await finish(tester);
    });
  });

  group('send quotation', () {
    /// Shows the quotation form in a dialog, like the real bottom sheet.
    Future<void> showForm(WidgetTester tester, ChatController c) async {
      Get.dialog<void>(
        Material(
          child: Form(
            key: c.quoteFormKey,
            child: Column(
              children: [
                TextFormField(controller: c.quoteTitle, validator: c.validateTitle),
                TextFormField(controller: c.quoteHours, validator: c.validateHours),
                TextFormField(controller: c.quoteRate, validator: c.validateRate),
                TextFormField(controller: c.quoteParts, validator: c.validateOptionalAmount),
                TextFormField(controller: c.quoteMaterial, validator: c.validateOptionalAmount),
              ],
            ),
          ),
        ),
      );
      await pumpTransitions(tester);
    }

    testWidgets('valid form → sendQuotation with the draft, message inserted, sheet closed', (tester) async {
      when(() => chat.sendQuotation(_cid, any()))
          .thenAnswer((_) async => _message('m-quote', senderId: _technicianId, text: 'Quotation: Roof'));
      final controller = await openChat(tester, session: 'auth_session_technician_pending');
      await showForm(tester, controller);

      controller.quoteTitle.text = 'Roof';
      controller.quoteDescription.text = 'Fix tiles';
      controller.quoteHours.text = '2,5';
      controller.quoteRate.text = '60';
      controller.quoteParts.text = '10';
      controller.setVat(6);
      expect(controller.quoteDraft.value.laborHours, 2.5);

      await controller.submitQuotation();
      await pumpTransitions(tester);

      final draft = verify(() => chat.sendQuotation(_cid, captureAny())).captured.single as QuotationDraft;
      expect(draft.toJson(), {
        'title': 'Roof',
        'description': 'Fix tiles',
        'laborHours': 2.5,
        'hourlyRate': 60.0,
        'partsPrice': 10.0,
        'materialCost': 0.0,
        'vatRate': 6,
      });
      expect(controller.messages.first.id, 'm-quote');
      expect(find.byType(Form), findsNothing);
      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(find.text('Quotation sent.'), findsOneWidget);
      await finish(tester);
    });

    testWidgets('invalid form → nothing sent', (tester) async {
      final controller = await openChat(tester, session: 'auth_session_technician_pending');
      await showForm(tester, controller);

      controller.quoteHours.text = '0.1';
      await controller.submitQuotation();
      await tester.pump();

      verifyNever(() => chat.sendQuotation(any(), any()));
      expect(find.text('Title is required'), findsOneWidget);
      expect(find.text('Labour hours must be at least 0.25'), findsOneWidget);
      Get.back<void>();
      await finish(tester);
    });

    testWidgets('send error → server message, form stays open', (tester) async {
      when(() => chat.sendQuotation(_cid, any())).thenThrow(const ApiException('Conversation closed'));
      final controller = await openChat(tester, session: 'auth_session_technician_pending');
      await showForm(tester, controller);

      controller.quoteTitle.text = 'Roof';
      controller.quoteHours.text = '1';
      controller.quoteRate.text = '50';
      await controller.submitQuotation();
      await tester.pump();

      expect(find.text('Conversation closed'), findsOneWidget);
      expect(find.byType(Form), findsOneWidget);
      expect(controller.isSendingQuote.value, isFalse);
      Get.back<void>();
      await finish(tester);
    });

    testWidgets('resetQuoteForm clears fields and VAT', (tester) async {
      final controller = await openChat(tester, session: 'auth_session_technician_pending');
      controller.quoteTitle.text = 'x';
      controller.quoteHours.text = '3';
      controller.setVat(6);

      controller.resetQuoteForm();

      expect(controller.quoteTitle.text, isEmpty);
      expect(controller.quoteVat.value, 21);
      expect(controller.quoteDraft.value.laborHours, 0);
      expect(controller.quoteDraft.value.vatRate, 21);
      await finish(tester);
    });
  });
}
