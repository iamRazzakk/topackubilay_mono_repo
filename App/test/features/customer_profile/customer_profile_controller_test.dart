import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/models/common_models.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/customer_profile/controllers/customer_profile_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

const _customerId = '6b1d088557e4163d36abd198';

ReviewModel _review(String id, int rating) => ReviewModel(
      id: id,
      code: 'RV-$id',
      rating: rating,
      author: const PartyRef(id: 'a', name: 'A'),
    );

void main() {
  late MockReviewRepository reviews;
  late MockChatRepository chat;

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    reviews = MockReviewRepository();
    chat = MockChatRepository();
    when(() => reviews.forTarget(any(), any(), page: any(named: 'page')))
        .thenAnswer((_) async => pageFixture('reviews_page', ReviewModel.fromJson));
    Get.put<ReviewRepository>(reviews);
    Get.put<ChatRepository>(chat);
  });

  tearDown(Get.reset);

  /// Opens the profile route with [args], then creates the controller.
  Future<CustomerProfileController> open(WidgetTester tester, Map<String, dynamic> args) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.toNamed(Routes.CUSTOMER_PROFILE, arguments: args);
    await pumpTransitions(tester);
    final controller = Get.put(CustomerProfileController());
    await tester.pump();
    return controller;
  }

  group('reviews', () {
    testWidgets('reads args and loads the customer\'s reviews', (tester) async {
      final controller = await open(tester, {'customerId': _customerId, 'name': 'Claire Customer', 'assetId': 'asset-1'});

      expect(controller.customerId, _customerId);
      expect(controller.name, 'Claire Customer');
      expect(controller.assetId, 'asset-1');
      expect(controller.conversationId, isNull);
      verify(() => reviews.forTarget('customer', _customerId, page: 1)).called(1);
      expect(controller.reviews.state.status.value, ViewStatus.success);
      expect(controller.reviews.items.single.rating, 5);
      expect(controller.average, 5);
    });

    testWidgets('name defaults to "Customer"; average of loaded reviews', (tester) async {
      when(() => reviews.forTarget(any(), any(), page: any(named: 'page')))
          .thenAnswer((_) async => pageOf([_review('1', 5), _review('2', 4), _review('3', 3)]));

      final controller = await open(tester, {'customerId': _customerId});

      expect(controller.name, 'Customer');
      expect(controller.average, 4);
    });

    testWidgets('empty → empty state, average 0', (tester) async {
      when(() => reviews.forTarget(any(), any(), page: any(named: 'page'))).thenAnswer((_) async => pageOf(<ReviewModel>[]));

      final controller = await open(tester, {'customerId': _customerId});

      expect(controller.reviews.state.status.value, ViewStatus.empty);
      expect(controller.average, 0);
    });

    testWidgets('ApiException → error state with the message', (tester) async {
      when(() => reviews.forTarget(any(), any(), page: any(named: 'page'))).thenThrow(const ApiException('Not found', statusCode: 404));

      final controller = await open(tester, {'customerId': _customerId});

      expect(controller.reviews.state.status.value, ViewStatus.error);
      expect(controller.reviews.state.errorMessage.value, 'Not found');
    });
  });

  group('chat', () {
    testWidgets('existing conversation → opens it without starting one', (tester) async {
      final controller = await open(tester, {'customerId': _customerId, 'name': 'Claire', 'conversationId': 'conv-1'});

      await controller.chat();
      await pumpTransitions(tester);

      verifyNever(() => chat.start(customerId: any(named: 'customerId'), assetId: any(named: 'assetId')));
      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': 'conv-1', 'title': 'Claire'});
    });

    testWidgets('no conversation → starts one for the customer and asset, then opens it', (tester) async {
      when(() => chat.start(customerId: any(named: 'customerId'), assetId: any(named: 'assetId')))
          .thenAnswer((_) async => ConversationModel.fromJson(loadFixtureMap('conversation')));
      final controller = await open(tester, {'customerId': _customerId, 'name': 'Claire', 'assetId': 'asset-1', 'conversationId': null});

      await controller.chat();
      await pumpTransitions(tester);

      verify(() => chat.start(customerId: _customerId, assetId: 'asset-1')).called(1);
      expect(controller.conversationId, '6b1d088757e4163d36abd1a4');
      expect(controller.isStartingChat.value, isFalse);
      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': '6b1d088757e4163d36abd1a4', 'title': 'Water tank'});

      // Second tap reuses the started conversation.
      Get.back<void>();
      await pumpTransitions(tester);
      await controller.chat();
      await pumpTransitions(tester);
      verifyNever(() => chat.start(customerId: any(named: 'customerId'), assetId: any(named: 'assetId')));
    });

    testWidgets('started conversation without a title → uses the customer name', (tester) async {
      when(() => chat.start(customerId: any(named: 'customerId'), assetId: any(named: 'assetId'))).thenAnswer(
        (_) async => const ConversationModel(id: 'c9', title: '', counterpart: PartyRef(id: _customerId, name: 'Claire')),
      );
      final controller = await open(tester, {'customerId': _customerId, 'name': 'Claire', 'conversationId': ''});

      await controller.chat();
      await pumpTransitions(tester);

      verify(() => chat.start(customerId: _customerId)).called(1);
      expect(Get.arguments, {'conversationId': 'c9', 'title': 'Claire'});
    });

    testWidgets('start error → snackbar, stays on the profile', (tester) async {
      when(() => chat.start(customerId: any(named: 'customerId'), assetId: any(named: 'assetId')))
          .thenThrow(const ApiException('Subscription required', statusCode: 402));
      final controller = await open(tester, {'customerId': _customerId});

      await controller.chat();
      await tester.pump();

      expect(find.text('Subscription required'), findsOneWidget);
      expect(Get.currentRoute, Routes.CUSTOMER_PROFILE);
      expect(controller.isStartingChat.value, isFalse);
      expect(controller.conversationId, isNull);
      await settleSnackbars(tester);
    });
  });
}
