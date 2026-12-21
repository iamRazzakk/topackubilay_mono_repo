import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/artisan_models.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/features/artisan/controllers/artisan_list_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockArtisanRepository artisans;
  late MockChatRepository chats;
  final page = pageFixture('artisans_page', ArtisanModel.fromJson);
  final conversation = ConversationModel.fromJson(loadFixtureMap('conversation'));

  void stubList(Future<dynamic> Function(Invocation) answer) {
    when(() => artisans.list(
          page: any(named: 'page'),
          categoryId: any(named: 'categoryId'),
          type: any(named: 'type'),
        )).thenAnswer((invocation) async => await answer(invocation));
  }

  setUp(() {
    Get.testMode = true;
    Get.routing.args = null;
    artisans = MockArtisanRepository();
    chats = MockChatRepository();
    stubList((_) async => page);
    Get.put<ArtisanRepository>(artisans);
    Get.put<ChatRepository>(chats);
  });

  tearDown(Get.reset);

  ArtisanListController create() => Get.put(ArtisanListController());

  group('load', () {
    test('no arguments: all artisans, title "Artisans"', () async {
      final controller = create();
      await pumpEventQueue();

      expect(controller.title, 'Artisans');
      expect(controller.categoryId, isNull);
      expect(controller.list.state.isSuccess, isTrue);
      expect(controller.list.items.length, page.items.length);
      verify(() => artisans.list(page: 1, categoryId: null, type: null)).called(1);
    });

    test('category arguments filter the list and set the title', () async {
      Get.routing.args = {'categoryId': 'cat-1', 'categoryName': 'Electricians'};
      final controller = create();
      await pumpEventQueue();

      expect(controller.title, 'Electricians');
      verify(() => artisans.list(page: 1, categoryId: 'cat-1', type: null)).called(1);
    });

    test('empty list', () async {
      stubList((_) async => pageOf(<ArtisanModel>[]));
      final controller = create();
      await pumpEventQueue();

      expect(controller.list.state.isEmpty, isTrue);
    });

    test('error shows the server message', () async {
      stubList((_) async => throw const ApiException('Search unavailable', statusCode: 503));
      final controller = create();
      await pumpEventQueue();

      expect(controller.list.state.isError, isTrue);
      expect(controller.list.state.errorMessage.value, 'Search unavailable');
    });
  });

  test('setType refetches page 1 with the type; same type is a no-op', () async {
    final controller = create();
    await pumpEventQueue();

    controller.setType('company');
    await pumpEventQueue();
    verify(() => artisans.list(page: 1, categoryId: null, type: 'company')).called(1);

    controller.setType('company');
    await pumpEventQueue();
    verifyNever(() => artisans.list(page: 1, categoryId: null, type: 'company'));

    controller.setType(null);
    await pumpEventQueue();
    verify(() => artisans.list(page: 1, categoryId: null, type: null)).called(2);
  });

  test('loadMore asks for the next page and appends', () async {
    stubList((invocation) async {
      final requested = invocation.namedArguments[#page] as int;
      return pageOf([page.items[requested - 1]], page: requested, totalPages: 2);
    });
    final controller = create();
    await pumpEventQueue();
    expect(controller.list.hasMore.value, isTrue);

    await controller.list.loadMore();

    verify(() => artisans.list(page: 2, categoryId: null, type: null)).called(1);
    expect(controller.list.items.map((a) => a.id), [page.items[0].id, page.items[1].id]);
    expect(controller.list.hasMore.value, isFalse);
  });

  testWidgets('openArtisan → ARTISAN_DETAILS with type and id', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.ARTISANS);
    final controller = create();
    controller.openArtisan(page.items.first);
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.ARTISAN_DETAILS);
    expect(Get.arguments, {'type': 'technician', 'id': page.items.first.id});
  });

  testWidgets('chat starts a conversation and opens it', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.ARTISANS);
    final company = page.items.last;
    when(() => chats.start(providerType: 'company', providerId: company.id)).thenAnswer((_) async => conversation);
    final controller = create();

    final future = controller.chat(company);
    expect(controller.chattingId.value, company.id);
    await future;
    await pumpTransitions(tester);

    expect(controller.chattingId.value, isNull);
    expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
    expect(Get.arguments, {'conversationId': conversation.id, 'title': conversation.counterpart.name});
  });

  testWidgets('chat failure shows the error and stays', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.ARTISANS);
    when(() => chats.start(providerType: any(named: 'providerType'), providerId: any(named: 'providerId')))
        .thenThrow(const ApiException('Provider unavailable', statusCode: 409));
    final controller = create();

    await controller.chat(page.items.first);
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.ARTISANS);
    expect(find.text('Provider unavailable'), findsOneWidget);
    expect(controller.chattingId.value, isNull);
    await settleSnackbars(tester);
  });

  test('chat is ignored while another chat is opening', () async {
    final controller = create();
    controller.chattingId.value = 'busy';

    await controller.chat(page.items.first);

    verifyZeroInteractions(chats);
  });
}
