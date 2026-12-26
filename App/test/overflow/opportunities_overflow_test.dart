import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/asset_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';
import 'package:topackubilay/features/opportunities/controllers/opportunities_controller.dart';
import 'package:topackubilay/features/opportunities/views/opportunities_view.dart';
import 'package:topackubilay/features/opportunities/views/widgets/opportunity_card.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

/// Opportunities with long titles, categories, customer names, unknown
/// (long) urgency and dispatch/annual kinds; no images (no network in tests).
List<OpportunityModel> longOpportunities() {
  final base =
      (loadFixtureMap('opportunities_page')['items'] as List).first
          as Map<String, dynamic>;
  return [
    for (final (i, text) in [longText, longWord].indexed)
      OpportunityModel.fromJson({
        ...base,
        'id': 'o$i',
        'kind': i == 0 ? 'dispatch' : 'annual_recurring',
        'urgency': i == 0 ? 'some_very_long_unknown_urgency_level' : 'medium',
        'title': text,
        'category': text,
        'description': longText,
        'distanceKm': 12345.6,
        'customer': {
          'id': 'c',
          'name': i == 0 ? longName : longWord,
          'isOnline': true,
        },
        'images': <String>[],
      }),
  ];
}

void main() {
  setUpAll(registerFallbacks);
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  overflowMatrix('OpportunityCard with long data', (
    tester,
    size,
    locale,
  ) async {
    await pumpForOverflow(
      tester,
      Column(
        children: [
          for (final o in longOpportunities())
            OpportunityCard(opportunity: o, onTap: () {}),
        ],
      ),
      size: size,
      locale: locale,
      wrapInScaffold: true,
    );
    expectNoOverflow(tester);
  });

  overflowMatrix('OpportunitiesView with a long first name', (
    tester,
    size,
    locale,
  ) async {
    final assets = MockAssetRepository();
    when(
      () => assets.opportunities(
        page: any(named: 'page'),
        kind: any(named: 'kind'),
      ),
    ).thenAnswer((_) async => pageOf(longOpportunities()));
    Get.put<AssetRepository>(assets);
    Get.put<SessionService>(
      withLifecycle(
        fakeSession(
          user: UserModel.fromJson({
            ...loadFixtureMap('profile_user'),
            'role': 'technician',
            'name': longName,
            'firstName': longWord,
          }),
        ),
      ),
    );
    Get.put(OpportunitiesController());
    await pumpForOverflow(
      tester,
      const OpportunitiesView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    expect(find.byType(OpportunityCard), findsWidgets);
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -2000));
    await tester.pump();
    expectNoOverflow(tester);
  });
}
