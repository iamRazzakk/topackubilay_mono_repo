import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/artisan_models.dart';
import 'package:topackubilay/data/models/chat_models.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/artisan/controllers/artisan_details_controller.dart';
import 'package:topackubilay/features/artisan/controllers/old_project_details_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockArtisanRepository artisans;
  late MockReviewRepository reviews;
  late MockChatRepository chats;

  final detail = ArtisanDetail.fromJson(loadFixtureMap('artisan_detail_technician'));
  final projects = pageFixture('artisan_projects_page', ArtisanProject.fromJson);
  final reviewPage = pageFixture('reviews_page', ReviewModel.fromJson);
  final conversation = ConversationModel.fromJson(loadFixtureMap('conversation'));
  const id = 'tech-1';

  setUp(() {
    Get.testMode = true;
    Get.routing.args = {'type': 'technician', 'id': id};
    artisans = MockArtisanRepository();
    reviews = MockReviewRepository();
    chats = MockChatRepository();
    when(() => artisans.detail(any(), any())).thenAnswer((_) async => detail);
    when(() => artisans.projects(any(), any(), page: any(named: 'page'))).thenAnswer((_) async => projects);
    when(() => reviews.forTarget(any(), any(), page: any(named: 'page'))).thenAnswer((_) async => reviewPage);
    Get.put<ArtisanRepository>(artisans);
    Get.put<ReviewRepository>(reviews);
    Get.put<ChatRepository>(chats);
  });

  tearDown(Get.reset);

  ArtisanDetailsController create() => Get.put(ArtisanDetailsController());

  group('ArtisanDetailsController', () {
    test('loads detail, reviews and projects for the argument', () async {
      final controller = create();
      expect(controller.state.isLoading, isTrue);
      await pumpEventQueue();

      expect(controller.type, 'technician');
      expect(controller.id, id);
      expect(controller.isCompany, isFalse);
      expect(controller.state.isSuccess, isTrue);
      expect(controller.detail.value?.id, detail.id);
      expect(controller.reviews.items.length, reviewPage.items.length);
      expect(controller.projects.items.length, projects.items.length);
      verify(() => artisans.detail('technician', id)).called(1);
      verify(() => reviews.forTarget('technician', id, page: 1)).called(1);
      verify(() => artisans.projects('technician', id, page: 1)).called(1);
    });

    test('company arguments', () async {
      Get.routing.args = {'type': 'company', 'id': 'co-1'};
      final controller = create();
      await pumpEventQueue();

      expect(controller.isCompany, isTrue);
      verify(() => artisans.detail('company', 'co-1')).called(1);
      verify(() => reviews.forTarget('company', 'co-1', page: 1)).called(1);
    });

    test('missing id → error without calling the API', () async {
      Get.routing.args = null;
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'This profile is not available.');
      verifyZeroInteractions(artisans);
      verifyZeroInteractions(reviews);
    });

    test('detail error → error state with the message', () async {
      when(() => artisans.detail(any(), any())).thenThrow(const ApiException('Artisan not found', statusCode: 404));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'Artisan not found');
    });

    test('empty reviews / projects tabs', () async {
      when(() => artisans.projects(any(), any(), page: any(named: 'page'))).thenAnswer((_) async => pageOf(<ArtisanProject>[]));
      when(() => reviews.forTarget(any(), any(), page: any(named: 'page'))).thenAnswer((_) async => pageOf(<ReviewModel>[]));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isSuccess, isTrue);
      expect(controller.reviews.state.isEmpty, isTrue);
      expect(controller.projects.state.isEmpty, isTrue);
    });

    test('refresh is silent and refetches everything', () async {
      final controller = create();
      await pumpEventQueue();
      final statuses = [];
      controller.state.status.listen(statuses.add);

      await controller.load(refresh: true);
      await pumpEventQueue();

      expect(statuses.where((s) => s.toString().contains('loading')), isEmpty);
      verify(() => artisans.detail('technician', id)).called(2);
      verify(() => reviews.forTarget('technician', id, page: 1)).called(2);
      verify(() => artisans.projects('technician', id, page: 1)).called(2);
    });

    test('reviews pagination asks for page 2', () async {
      when(() => reviews.forTarget(any(), any(), page: any(named: 'page'))).thenAnswer((invocation) async =>
          pageOf(reviewPage.items, page: invocation.namedArguments[#page] as int, totalPages: 2));
      final controller = create();
      await pumpEventQueue();

      await controller.reviews.loadMore();

      verify(() => reviews.forTarget('technician', id, page: 2)).called(1);
      expect(controller.reviews.items.length, reviewPage.items.length * 2);
    });

    testWidgets('openProject → OLD_PROJECT_DETAILS with the project', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.ARTISAN_DETAILS);
      Get.routing.args = {'type': 'technician', 'id': id};
      final controller = create();
      await tester.pump();
      controller.openProject(projects.items.first);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.OLD_PROJECT_DETAILS);
      expect((Get.arguments as Map)['project'], same(projects.items.first));
    });

    testWidgets('startChat opens the conversation', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.ARTISAN_DETAILS);
      Get.routing.args = {'type': 'technician', 'id': id};
      when(() => chats.start(providerType: 'technician', providerId: id)).thenAnswer((_) async => conversation);
      final controller = create();
      await tester.pump();

      final future = controller.startChat();
      expect(controller.isStartingChat.value, isTrue);
      await future;
      await pumpTransitions(tester);

      expect(controller.isStartingChat.value, isFalse);
      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': conversation.id, 'title': conversation.counterpart.name});
    });

    testWidgets('startChat failure shows a snackbar', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.ARTISAN_DETAILS);
      Get.routing.args = {'type': 'technician', 'id': id};
      when(() => chats.start(providerType: any(named: 'providerType'), providerId: any(named: 'providerId')))
          .thenThrow(const ApiException('Chat is not available', statusCode: 403));
      final controller = create();
      await tester.pump();

      await controller.startChat();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.ARTISAN_DETAILS);
      expect(find.text('Chat is not available'), findsOneWidget);
      expect(controller.isStartingChat.value, isFalse);
      await settleSnackbars(tester);
    });

    test('startChat does nothing without an id or while starting', () async {
      Get.routing.args = null;
      final noId = create();
      await noId.startChat();
      Get.delete<ArtisanDetailsController>();

      Get.routing.args = {'type': 'technician', 'id': id};
      final busy = create();
      busy.isStartingChat.value = true;
      await busy.startChat();

      verifyZeroInteractions(chats);
    });
  });

  group('OldProjectDetailsController', () {
    test('reads the project argument', () {
      Get.routing.args = {'project': projects.items.first};
      final controller = Get.put(OldProjectDetailsController());

      expect(controller.project, same(projects.items.first));
      expect(controller.photoIndex.value, 0);
    });

    test('missing or wrong argument → null project', () {
      Get.routing.args = {'project': 'not a project'};
      expect(Get.put(OldProjectDetailsController()).project, isNull);
      Get.delete<OldProjectDetailsController>();

      Get.routing.args = null;
      expect(Get.put(OldProjectDetailsController()).project, isNull);
    });
  });
}
