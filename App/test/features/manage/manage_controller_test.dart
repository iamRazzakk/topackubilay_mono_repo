import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/service_category_model.dart';
import 'package:topackubilay/data/models/technician_profile_model.dart';
import 'package:topackubilay/features/manage/controllers/manage_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockTechnicianRepository technicians;
  late MockCatalogRepository catalog;
  late MockUploadRepository uploads;

  final me = TechnicianMe.fromJson(loadFixtureMap('technician_me'));
  final activeCategories =
      (loadFixture('service_categories') as List).map((json) => ServiceCategoryModel.fromJson((json as Map).cast<String, dynamic>())).toList();
  const inactive = ServiceCategoryModel(id: 'inactive-1', name: 'Hidden', isActive: false);

  setUp(() {
    Get.testMode = true;
    technicians = MockTechnicianRepository();
    catalog = MockCatalogRepository();
    uploads = MockUploadRepository();
    when(() => technicians.me()).thenAnswer((_) async => me);
    when(() => catalog.categories()).thenAnswer((_) async => [...activeCategories, inactive]);
  });

  tearDown(Get.reset);

  Future<ManageController> create(WidgetTester tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final controller = Get.put(ManageController(technicians, catalog, uploads));
    await tester.pump();
    return controller;
  }

  group('load', () {
    testWidgets('technician_me fixture fills every section', (tester) async {
      final c = await create(tester);

      expect(c.state.status.value, ViewStatus.success);
      expect(c.me.value, same(me));
      expect(c.profile, same(me.profile));
      expect(c.openHour.value, '08:00');
      expect(c.closeHour.value, '18:00');
      expect(c.dispatchZoneKm.value, 30.0);
      expect(c.routeOpportunities.value, isTrue);
      expect(c.selectedCategoryIds, {'6b1ce60fc082ac8fe161fe58'});
      expect(c.services.map((s) => s.id), ['6b1d088657e4163d36abd19c', '6b1d088657e4163d36abd19e']);
      expect(c.services.last.isEmergency, isTrue);
      expect(c.vatController.text, 'BE 0123.456.789');
      expect(c.cbeDocumentName.value, isNull);
      expect(c.allCategories.length, activeCategories.length);
      expect(c.allCategories.any((category) => category.id == inactive.id), isFalse);
    });

    testWidgets('error → state error with the server message', (tester) async {
      when(() => technicians.me()).thenThrow(const ApiException('Technician profile not found', statusCode: 404));
      final c = await create(tester);

      expect(c.state.status.value, ViewStatus.error);
      expect(c.state.errorMessage.value, 'Technician profile not found');
      expect(c.me.value, isNull);
    });

    testWidgets('categories loaded once; refresh reloads them silently', (tester) async {
      final c = await create(tester);
      verify(() => catalog.categories()).called(1);

      await c.load();
      verifyNever(() => catalog.categories());

      await c.load(refresh: true);
      verify(() => catalog.categories()).called(1);
      verify(() => technicians.me()).called(3);
      expect(c.state.status.value, ViewStatus.success);
    });
  });

  group('operations', () {
    test('time parse/format helpers', () {
      final c = ManageController(technicians, catalog, uploads);
      expect(c.parseTime('07:45'), const TimeOfDay(hour: 7, minute: 45));
      expect(c.parseTime('bad'), const TimeOfDay(hour: 8, minute: 0));
      expect(c.parseTime('25:99'), const TimeOfDay(hour: 23, minute: 59));
      expect(c.formatTime(const TimeOfDay(hour: 9, minute: 5)), '09:05');
      c.setOpenHour(const TimeOfDay(hour: 6, minute: 30));
      c.setCloseHour(const TimeOfDay(hour: 20, minute: 0));
      expect(c.openHour.value, '06:30');
      expect(c.closeHour.value, '20:00');
      c.setDispatchZone(42.6);
      expect(c.dispatchZoneKm.value, 43.0);
      c.onClose();
    });

    testWidgets('saveHours sends open and close hours', (tester) async {
      when(() => technicians.updateOperations(openHour: any(named: 'openHour'), closeHour: any(named: 'closeHour')))
          .thenAnswer((_) async {});
      final c = await create(tester);
      c.setOpenHour(const TimeOfDay(hour: 7, minute: 0));
      c.setCloseHour(const TimeOfDay(hour: 17, minute: 30));

      await c.saveHours();
      await tester.pump();

      verify(() => technicians.updateOperations(openHour: '07:00', closeHour: '17:30')).called(1);
      expect(find.text('Working hours saved'), findsOneWidget);
      expect(c.isSavingHours.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('saveHours with open >= close → error, no request', (tester) async {
      final c = await create(tester);
      c.setOpenHour(const TimeOfDay(hour: 18, minute: 0));
      c.setCloseHour(const TimeOfDay(hour: 18, minute: 0));

      await c.saveHours();
      await tester.pump();

      verifyNever(() => technicians.updateOperations(openHour: any(named: 'openHour'), closeHour: any(named: 'closeHour')));
      expect(find.text('Closing time must be after opening time.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('saveZone sends the dispatch zone', (tester) async {
      when(() => technicians.updateOperations(dispatchZoneKm: any(named: 'dispatchZoneKm'))).thenAnswer((_) async {});
      final c = await create(tester);
      c.setDispatchZone(55);

      await c.saveZone();
      await tester.pump();

      verify(() => technicians.updateOperations(dispatchZoneKm: 55.0)).called(1);
      expect(find.text('Dispatch zone saved'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('saveRoute sends the route flag', (tester) async {
      when(() => technicians.updateOperations(routeOpportunitiesEnabled: any(named: 'routeOpportunitiesEnabled')))
          .thenAnswer((_) async {});
      final c = await create(tester);
      c.routeOpportunities.value = false;

      await c.saveRoute();
      await tester.pump();

      verify(() => technicians.updateOperations(routeOpportunitiesEnabled: false)).called(1);
      expect(find.text('Route opportunities saved'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('save error → server message, flag reset', (tester) async {
      when(() => technicians.updateOperations(dispatchZoneKm: any(named: 'dispatchZoneKm')))
          .thenThrow(const ApiException('Zone too large', statusCode: 400));
      final c = await create(tester);

      await c.saveZone();
      await tester.pump();

      expect(find.text('Zone too large'), findsOneWidget);
      expect(c.isSavingZone.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('a save already running is ignored', (tester) async {
      final c = await create(tester);
      c.isSavingZone.value = true;

      await c.saveZone();

      verifyNever(() => technicians.updateOperations(dispatchZoneKm: any(named: 'dispatchZoneKm')));
    });
  });

  group('categories', () {
    testWidgets('toggle then save sends the selected ids', (tester) async {
      when(() => technicians.setCategories(any())).thenAnswer((_) async {});
      final c = await create(tester);
      c.toggleCategory('6b1ce60fc082ac8fe161fe59', true);
      c.toggleCategory('6b1ce60fc082ac8fe161fe58', false);

      await c.saveCategories();
      await tester.pump();

      verify(() => technicians.setCategories(['6b1ce60fc082ac8fe161fe59'])).called(1);
      expect(find.text('Categories saved'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('nothing selected → error, no request', (tester) async {
      final c = await create(tester);
      c.toggleCategory('6b1ce60fc082ac8fe161fe58', false);

      await c.saveCategories();
      await tester.pump();

      verifyNever(() => technicians.setCategories(any()));
      expect(find.text('Select at least one category.'), findsOneWidget);
      await settleSnackbars(tester);
    });
  });

  group('services', () {
    testWidgets('add → addService args, success, reload, true', (tester) async {
      when(() => technicians.addService(name: any(named: 'name'), price: any(named: 'price'), level: any(named: 'level')))
          .thenAnswer((_) async {});
      final c = await create(tester);

      final ok = await c.saveService(name: 'Boiler repair', price: 90, level: 'emergency');
      await tester.pump();

      expect(ok, isTrue);
      verify(() => technicians.addService(name: 'Boiler repair', price: 90, level: 'emergency')).called(1);
      verify(() => technicians.me()).called(2);
      expect(find.text('Service added'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('update → updateService(id, ...), true', (tester) async {
      when(() => technicians.updateService(any(), name: any(named: 'name'), price: any(named: 'price'), level: any(named: 'level')))
          .thenAnswer((_) async {});
      final c = await create(tester);
      final existing = c.services.first;

      final ok = await c.saveService(existing: existing, name: 'Plumbing+', price: 70, level: 'regular');
      await tester.pump();

      expect(ok, isTrue);
      verify(() => technicians.updateService(existing.id, name: 'Plumbing+', price: 70, level: 'regular')).called(1);
      verify(() => technicians.me()).called(2);
      expect(find.text('Service updated'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('error → false with server message, no reload', (tester) async {
      when(() => technicians.addService(name: any(named: 'name'), price: any(named: 'price'), level: any(named: 'level')))
          .thenThrow(const ApiException('Price must be positive', statusCode: 400));
      final c = await create(tester);

      final ok = await c.saveService(name: 'X', price: -1, level: 'regular');
      await tester.pump();

      expect(ok, isFalse);
      verify(() => technicians.me()).called(1);
      expect(find.text('Price must be positive'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('remove → removeService(id), reload, flag reset', (tester) async {
      when(() => technicians.removeService(any())).thenAnswer((_) async {});
      final c = await create(tester);
      final service = c.services.first;

      final future = c.removeService(service);
      expect(c.deletingServiceId.value, service.id);
      await future;
      await tester.pump();

      verify(() => technicians.removeService(service.id)).called(1);
      verify(() => technicians.me()).called(2);
      expect(c.deletingServiceId.value, isNull);
      expect(find.text('Service removed'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('remove error → message, flag reset', (tester) async {
      when(() => technicians.removeService(any())).thenThrow(const ApiException('Service in use', statusCode: 409));
      final c = await create(tester);

      await c.removeService(c.services.first);
      await tester.pump();

      expect(c.deletingServiceId.value, isNull);
      expect(find.text('Service in use'), findsOneWidget);
      await settleSnackbars(tester);
    });
  });

  group('verification', () {
    testWidgets('empty VAT → error, no request', (tester) async {
      final c = await create(tester);
      c.vatController.text = '   ';

      await c.saveVat();
      await tester.pump();

      verifyNever(() => technicians.updateVerification(vatNumber: any(named: 'vatNumber')));
      expect(find.text('Corporate VAT is required.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('VAT saved trimmed', (tester) async {
      when(() => technicians.updateVerification(vatNumber: any(named: 'vatNumber'))).thenAnswer((_) async {});
      final c = await create(tester);
      c.vatController.text = '  BE0876543210 ';

      await c.saveVat();
      await tester.pump();

      verify(() => technicians.updateVerification(vatNumber: 'BE0876543210')).called(1);
      expect(find.text('VAT number saved'), findsOneWidget);
      expect(c.isSavingVat.value, isFalse);
      await settleSnackbars(tester);
    });
  });
}
