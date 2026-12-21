import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/agenda/controllers/task_evidence_submit_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

class MockPhotoPicker extends Mock implements PhotoPicker {}

XFile photo(String name) => XFile.fromData(Uint8List.fromList([1, 2, 3]), name: name, path: name);

void main() {
  late MockJobRepository jobs;
  late MockUploadRepository uploads;
  late MockPhotoPicker picker;
  final inProgressJson = {...loadFixtureMap('job_escrow_funded'), 'status': JobStatus.inProgress};
  final job = JobModel.fromJson(inProgressJson);
  final escrowJob = JobModel.fromJson(loadFixtureMap('job_escrow_funded'));

  setUp(() {
    Get.testMode = true;
    jobs = MockJobRepository();
    uploads = MockUploadRepository();
    picker = MockPhotoPicker();
    when(() => jobs.get(job.id)).thenAnswer((_) async => job);
    when(() => uploads.upload(
          purpose: any(named: 'purpose'),
          bytes: any(named: 'bytes'),
          fileName: any(named: 'fileName'),
        )).thenAnswer((invocation) async {
      final name = invocation.namedArguments[#fileName] as String;
      return UploadedFile(key: 'key/$name', name: name, contentType: 'image/jpeg');
    });
  });

  tearDown(Get.reset);

  TaskEvidenceSubmitController create() => Get.put(TaskEvidenceSubmitController(jobs, uploads, picker));

  /// Opens the evidence route (args + a Form bound to the controller), as the
  /// real binding/view would. Returns the controller and the route's result.
  Future<(TaskEvidenceSubmitController, Future<dynamic>)> openEvidence(WidgetTester tester, {Object? arguments}) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final result = Get.to<dynamic>(
      () {
        final c = Get.isRegistered<TaskEvidenceSubmitController>() ? Get.find<TaskEvidenceSubmitController>() : create();
        return Scaffold(
          body: Form(
            key: c.formKey,
            child: TextFormField(
              controller: c.summaryController,
              validator: (value) => (value ?? '').trim().isEmpty ? 'Summary is required' : null,
            ),
          ),
        );
      },
      routeName: Routes.TECHNICIAN_EVIDENCE,
      arguments: arguments ?? {'jobId': job.id},
    );
    await pumpTransitions(tester);
    return (Get.find<TaskEvidenceSubmitController>(), result!);
  }

  group('load', () {
    testWidgets('reads jobId from arguments and loads the job', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      Get.toNamed(Routes.TECHNICIAN_EVIDENCE, arguments: {'jobId': job.id});
      await pumpTransitions(tester);
      final c = create();
      await tester.pump();
      expect(c.jobId, job.id);
      verify(() => jobs.get(job.id)).called(1);
      expect(c.state.isSuccess, isTrue);
      expect(c.job.value?.id, job.id);
      expect(c.canSubmit, isTrue);
    });

    testWidgets('job not in progress → cannot submit', (tester) async {
      when(() => jobs.get(job.id)).thenAnswer((_) async => escrowJob);
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      Get.toNamed(Routes.TECHNICIAN_EVIDENCE, arguments: {'jobId': job.id});
      await pumpTransitions(tester);
      final c = create();
      await tester.pump();
      expect(c.canSubmit, isFalse);
    });

    testWidgets('missing jobId → error state, no request', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      Get.toNamed(Routes.TECHNICIAN_EVIDENCE);
      await pumpTransitions(tester);
      final c = create();
      await tester.pump();
      expect(c.state.isError, isTrue);
      expect(c.state.errorMessage.value, 'This job could not be found.');
      verifyNever(() => jobs.get(any()));
    });

    testWidgets('ApiException → error state with message', (tester) async {
      when(() => jobs.get(job.id)).thenThrow(const ApiException('Job not found', statusCode: 404));
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      Get.toNamed(Routes.TECHNICIAN_EVIDENCE, arguments: {'jobId': job.id});
      await pumpTransitions(tester);
      final c = create();
      await tester.pump();
      expect(c.state.isError, isTrue);
      expect(c.state.errorMessage.value, 'Job not found');
    });
  });

  group('photos', () {
    testWidgets('camera photo is uploaded as job evidence', (tester) async {
      when(() => picker.pick(fromCamera: true)).thenAnswer((_) async => photo('cam.jpg'));
      final (c, _) = await openEvidence(tester);
      await c.addFromCamera();

      final captured = verify(() => uploads.upload(
            purpose: UploadPurpose.jobEvidence,
            bytes: captureAny(named: 'bytes'),
            fileName: 'cam.jpg',
          )).captured;
      expect(captured.single, [1, 2, 3]);
      expect(c.photos.single.key, 'key/cam.jpg');
      expect(c.photos.single.isUploading, isFalse);
      expect(c.uploadedCount, 1);
      expect(c.uploadingCount, 0);
    });

    testWidgets('camera cancelled → nothing added', (tester) async {
      when(() => picker.pick(fromCamera: true)).thenAnswer((_) async => null);
      final (c, _) = await openEvidence(tester);
      await c.addFromCamera();
      expect(c.photos, isEmpty);
      verifyNever(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')));
    });

    testWidgets('gallery picks several, limited by remaining room', (tester) async {
      when(() => picker.pickMany(limit: any(named: 'limit'))).thenAnswer((_) async => [photo('a.jpg'), photo('b.jpg')]);
      final (c, _) = await openEvidence(tester);
      await c.addFromGallery();
      verify(() => picker.pickMany(limit: TaskEvidenceSubmitController.maxPhotos)).called(1);
      expect(c.photos.map((p) => p.key), ['key/a.jpg', 'key/b.jpg']);

      await c.addFromGallery();
      verify(() => picker.pickMany(limit: TaskEvidenceSubmitController.maxPhotos - 2)).called(1);
      expect(c.photos.length, 4);
    });

    testWidgets('full → info snackbar, picker not opened', (tester) async {
      when(() => picker.pickMany(limit: any(named: 'limit')))
          .thenAnswer((_) async => [for (var i = 0; i < 25; i++) photo('p$i.jpg')]);
      final (c, _) = await openEvidence(tester);
      await c.addFromGallery();
      expect(c.photos.length, TaskEvidenceSubmitController.maxPhotos);

      await c.addFromCamera();
      await tester.pump();
      verifyNever(() => picker.pick(fromCamera: any(named: 'fromCamera')));
      expect(find.text('You can add up to 20 photos.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('upload failure → failed + message; retry uploads again; remove', (tester) async {
      when(() => picker.pick(fromCamera: true)).thenAnswer((_) async => photo('cam.jpg'));
      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenThrow(const ApiException('Upload failed', statusCode: 500));
      final (c, _) = await openEvidence(tester);
      await c.addFromCamera();
      await tester.pump();

      final failed = c.photos.single;
      expect(failed.failed, isTrue);
      expect(failed.key, isNull);
      expect(failed.isUploading, isFalse);
      expect(find.text('Upload failed'), findsOneWidget);

      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenAnswer((_) async => const UploadedFile(key: 'key/retry', name: 'cam.jpg', contentType: 'image/jpeg'));
      c.retry(failed);
      await tester.pump();
      expect(failed.failed, isFalse);
      expect(failed.key, 'key/retry');

      c.retry(failed); // not failed → no new upload
      await tester.pump();
      verify(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName'))).called(2);

      c.removePhoto(failed);
      expect(c.photos, isEmpty);
      await settleSnackbars(tester);
    });
  });

  group('submit', () {
    testWidgets('invalid form → no request', (tester) async {
      final (c, _) = await openEvidence(tester);
      await c.submit();
      await tester.pump();
      expect(find.text('Summary is required'), findsOneWidget);
      verifyNever(() => jobs.submitEvidence(any(),
          summary: any(named: 'summary'), note: any(named: 'note'), photoKeys: any(named: 'photoKeys')));
    });

    testWidgets('failed photo blocks submit', (tester) async {
      when(() => picker.pick(fromCamera: true)).thenAnswer((_) async => photo('cam.jpg'));
      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenThrow(const ApiException('Upload failed', statusCode: 500));
      final (c, _) = await openEvidence(tester);
      await c.addFromCamera();
      c.summaryController.text = 'Replaced the seal';
      await c.submit();
      await tester.pump();
      expect(find.text('Some photos failed to upload. Tap them to retry or remove them.'), findsOneWidget);
      verifyNever(() => jobs.submitEvidence(any(),
          summary: any(named: 'summary'), note: any(named: 'note'), photoKeys: any(named: 'photoKeys')));
      await settleSnackbars(tester);
    });

    testWidgets('success → submitEvidence args, back with true, success snackbar', (tester) async {
      when(() => picker.pickMany(limit: any(named: 'limit'))).thenAnswer((_) async => [photo('a.jpg'), photo('b.jpg')]);
      when(() => jobs.submitEvidence(any(),
          summary: any(named: 'summary'), note: any(named: 'note'), photoKeys: any(named: 'photoKeys'))).thenAnswer((_) async => job);
      final (c, result) = await openEvidence(tester);
      await c.addFromGallery();
      c.summaryController.text = '  Replaced the seal  ';
      c.noteController.text = '   ';

      await c.submit();
      await pumpTransitions(tester);

      verify(() => jobs.submitEvidence(job.id, summary: 'Replaced the seal', note: null, photoKeys: ['key/a.jpg', 'key/b.jpg']))
          .called(1);
      expect(await result, isTrue);
      expect(Get.currentRoute, Routes.MAIN);
      expect(find.text('Evidence submitted. The customer will review your work.'), findsOneWidget);
      expect(c.isSubmitting.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('note is sent when filled', (tester) async {
      when(() => jobs.submitEvidence(any(),
          summary: any(named: 'summary'), note: any(named: 'note'), photoKeys: any(named: 'photoKeys'))).thenAnswer((_) async => job);
      final (c, _) = await openEvidence(tester);
      c.summaryController.text = 'Done';
      c.noteController.text = ' Leftover parts in the garage ';
      await c.submit();
      await pumpTransitions(tester);
      verify(() => jobs.submitEvidence(job.id, summary: 'Done', note: 'Leftover parts in the garage', photoKeys: <String>[])).called(1);
      await settleSnackbars(tester);
    });

    testWidgets('ApiException → field errors + message, stays on screen', (tester) async {
      when(() => jobs.submitEvidence(any(),
              summary: any(named: 'summary'), note: any(named: 'note'), photoKeys: any(named: 'photoKeys')))
          .thenThrow(const ApiException('Validation failed', statusCode: 400, fieldErrors: {'summary': 'Too short'}));
      final (c, _) = await openEvidence(tester);
      c.summaryController.text = 'x';
      await c.submit();
      await pumpTransitions(tester);
      expect(c.fieldErrors, {'summary': 'Too short'});
      expect(find.text('Validation failed'), findsOneWidget);
      expect(Get.currentRoute, Routes.TECHNICIAN_EVIDENCE);
      expect(c.isSubmitting.value, isFalse);
      await settleSnackbars(tester);
    });
  });
}
