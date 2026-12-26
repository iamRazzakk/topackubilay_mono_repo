import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/features/activity/controllers/activity_controller.dart';
import 'package:topackubilay/features/activity/views/activity_view.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../home/lifecycle_support.dart';

/// Regression: the filter chips' Obx read `filterIndex` only inside the lazy
/// itemBuilder, which threw "improper use of a GetX" on device.
void main() {
  late MockJobRepository jobs;
  late StreamController<JsonMap> jobStream;

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    jobs = MockJobRepository();
    final socket = withLifecycle(MockSocketService());
    jobStream = StreamController<JsonMap>.broadcast();
    when(() => socket.onJobUpdated).thenAnswer((_) => jobStream.stream);
    final job = JobModel.fromJson(loadFixtureMap('job_completed'));
    when(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses')))
        .thenAnswer((_) async => pageOf([job]));
    Get.put<JobRepository>(jobs);
    Get.put<SocketService>(socket);
    Get.put<JobCheckout>(MockJobCheckout());
    Get.put(ActivityController());
  });

  tearDown(() async {
    await jobStream.close();
    Get.reset();
  });

  testWidgets('filter chips build and switch without a GetX error', (tester) async {
    await tester.pumpWidget(ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (_, _) => const GetMaterialApp(home: ActivityView()),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final chips = find.byType(ChoiceChip);
    expect(chips, findsWidgets);
    expect(tester.widget<ChoiceChip>(chips.first).selected, isTrue);

    await tester.tap(chips.at(1));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(tester.widget<ChoiceChip>(chips.at(1)).selected, isTrue);
    expect(tester.widget<ChoiceChip>(chips.first).selected, isFalse);
  });
}
