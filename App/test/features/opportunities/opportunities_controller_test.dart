import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/asset_model.dart';
import 'package:topackubilay/data/models/common_models.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';
import 'package:topackubilay/features/opportunities/controllers/opportunities_controller.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

/// Lets GetX start a mocked [GetxService].
T _service<T extends GetLifeCycleBase>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  return mock;
}

void main() {
  late MockAssetRepository assets;

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    assets = MockAssetRepository();
    when(() => assets.opportunities(page: any(named: 'page'), kind: any(named: 'kind')))
        .thenAnswer((_) async => pageFixture('opportunities_page', OpportunityModel.fromJson));
    Get.put<AssetRepository>(assets);
    Get.put<SessionService>(_service(fakeSession(user: userFromSession('auth_session_technician_pending'))));
  });

  tearDown(Get.reset);

  Future<OpportunitiesController> create() async {
    final controller = Get.put(OpportunitiesController());
    await pumpEventQueue();
    return controller;
  }

  group('load', () {
    test('loads page 1 with kind "all"', () async {
      final controller = await create();

      verify(() => assets.opportunities(page: 1, kind: 'all')).called(1);
      expect(controller.list.state.status.value, ViewStatus.success);
      expect(controller.list.items, hasLength(2));
      expect(controller.list.items.first.customer.name, 'Claire Customer');
      expect(controller.firstName, isNotEmpty);
    });

    test('empty → empty state', () async {
      when(() => assets.opportunities(page: any(named: 'page'), kind: any(named: 'kind')))
          .thenAnswer((_) async => pageOf(<OpportunityModel>[]));

      final controller = await create();

      expect(controller.list.state.status.value, ViewStatus.empty);
    });

    test('ApiException → error state with the message', () async {
      when(() => assets.opportunities(page: any(named: 'page'), kind: any(named: 'kind')))
          .thenThrow(const ApiException('Technician only', statusCode: 403));

      final controller = await create();

      expect(controller.list.state.status.value, ViewStatus.error);
      expect(controller.list.state.errorMessage.value, 'Technician only');
    });
  });

  group('filter', () {
    test('setKind reloads with the new kind', () async {
      final controller = await create();

      controller.setKind('dispatch');
      await pumpEventQueue();
      expect(controller.kind.value, 'dispatch');
      verify(() => assets.opportunities(page: 1, kind: 'dispatch')).called(1);

      controller.setKind('annual_recurring');
      await pumpEventQueue();
      verify(() => assets.opportunities(page: 1, kind: 'annual_recurring')).called(1);
    });

    test('same kind → no reload', () async {
      final controller = await create();
      clearInteractions(assets);

      controller.setKind('all');
      await pumpEventQueue();

      verifyNever(() => assets.opportunities(page: any(named: 'page'), kind: any(named: 'kind')));
    });

    test('load more keeps the current kind', () async {
      when(() => assets.opportunities(page: 1, kind: any(named: 'kind')))
          .thenAnswer((_) async => pageOf(<OpportunityModel>[], totalPages: 2));
      when(() => assets.opportunities(page: 2, kind: any(named: 'kind')))
          .thenAnswer((_) async => pageFixture('opportunities_page', OpportunityModel.fromJson));
      final controller = await create();
      controller.setKind('dispatch');
      await pumpEventQueue();

      await controller.list.loadMore();

      verify(() => assets.opportunities(page: 2, kind: 'dispatch')).called(1);
    });
  });

  group('navigation', () {
    testWidgets('open → CUSTOMER_PROFILE with customer, asset and conversation', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = Get.put(OpportunitiesController());
      await tester.pump();
      final opportunity = controller.list.items[1];

      controller.open(opportunity);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.CUSTOMER_PROFILE);
      expect(Get.arguments, {
        'customerId': '6b1d088557e4163d36abd198',
        'name': 'Claire Customer',
        'assetId': '6b1d088757e4163d36abd1a3',
        'conversationId': null,
      });
    });

    testWidgets('open passes an existing conversation id', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = Get.put(OpportunitiesController());
      await tester.pump();

      controller.open(const OpportunityModel(
        id: 'a1',
        kind: 'dispatch',
        urgency: 'high',
        title: 'Leak',
        customer: PartyRef(id: 'c1', name: 'Ann'),
        conversationId: 'conv-1',
      ));
      await pumpTransitions(tester);

      expect(Get.arguments, {'customerId': 'c1', 'name': 'Ann', 'assetId': 'a1', 'conversationId': 'conv-1'});
    });

    testWidgets('openNotifications → NOTIFICATIONS', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = Get.put(OpportunitiesController());
      await tester.pump();

      controller.openNotifications();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.NOTIFICATIONS);
    });
  });
}
