import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/data/models/service_category_model.dart';
import 'package:topackubilay/data/models/technician_profile_model.dart';
import 'package:topackubilay/features/manage/controllers/manage_controller.dart';
import 'package:topackubilay/features/manage/views/manage_view.dart';
import 'package:topackubilay/features/manage/views/widgets/manage_section_card.dart';
import 'package:topackubilay/features/manage/views/widgets/service_form_sheet.dart';

import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

void main() {
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  overflowMatrix('ManageSectionCard with long title, subtitle and trailing', (
    tester,
    size,
    locale,
  ) async {
    await pumpForOverflow(
      tester,
      ManageSectionCard(
        title: longWord,
        subtitle: longText,
        icon: Icons.handyman_outlined,
        trailing: const Text('12345 km'),
        child: Text(longText),
      ),
      size: size,
      locale: locale,
      wrapInScaffold: true,
    );
    expectNoOverflow(tester);
  });

  overflowMatrix('ServiceFormSheet editing a long service', (
    tester,
    size,
    locale,
  ) async {
    await pumpForOverflow(
      tester,
      ServiceFormSheet(
        service: TechnicianService.fromJson({
          'id': 's',
          'name': longText,
          'price': 123456789.99,
          'level': 'emergency',
        }),
        onSubmit: ({required name, required price, required level}) async =>
            true,
      ),
      size: size,
      locale: locale,
      wrapInScaffold: true,
    );
    expectNoOverflow(tester);
  }, withKeyboard: true);

  for (final status in ['rejected', 'pending']) {
    overflowMatrix('ManageView with long categories and services ($status)', (
      tester,
      size,
      locale,
    ) async {
      final technicians = MockTechnicianRepository();
      final catalog = MockCatalogRepository();
      final fixture = loadFixtureMap('technician_me');
      final profile = fixture['profile'] as Map<String, dynamic>;
      final me = TechnicianMe.fromJson({
        ...fixture,
        'profile': {
          ...profile,
          'verificationStatus': status,
          'rejectionReason': longText,
          'dispatchZoneKm': 300,
          'services': [
            for (final (i, name) in [longText, longWord, 'Plumbing'].indexed)
              {
                'id': 's$i',
                'name': name,
                'categoryId': 'c',
                'price': 123456789.99,
                'level': i.isEven ? 'emergency' : 'regular',
              },
          ],
        },
      });
      when(() => technicians.me()).thenAnswer((_) async => me);
      when(() => catalog.categories()).thenAnswer(
        (_) async => [
          ServiceCategoryModel(id: 'c1', name: longText),
          const ServiceCategoryModel(id: 'c2', name: longWord),
          const ServiceCategoryModel(id: 'c3', name: 'Plumbing'),
        ],
      );
      Get.put(ManageController(technicians, catalog, MockUploadRepository()));
      await pumpForOverflow(
        tester,
        const ManageView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      var sawLongService = false;
      for (var i = 0; i < 8; i++) {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -600));
        await tester.pump();
        expectNoOverflow(tester);
        sawLongService |= find.text(longWord).evaluate().isNotEmpty;
      }
      expect(sawLongService, isTrue);
    });
  }
}
