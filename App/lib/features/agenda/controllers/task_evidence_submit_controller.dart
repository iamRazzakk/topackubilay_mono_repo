import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/photo_picker.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';
import '../../../data/repositories/upload_repository.dart';

/// A picked evidence photo and its upload state.
class EvidencePhoto {
  EvidencePhoto({required this.bytes, required this.name});

  final Uint8List bytes;
  final String name;
  String? key;
  bool isUploading = true;
  bool failed = false;
}

/// Technician submits the end-of-job report.
/// Route arguments (Map): `jobId` (String, required).
class TaskEvidenceSubmitController extends GetxController {
  TaskEvidenceSubmitController(this._jobs, this._uploads, this._picker);

  final JobRepository _jobs;
  final UploadRepository _uploads;
  final PhotoPicker _picker;

  static const maxPhotos = 20;

  final ViewState state = ViewState();
  final Rxn<JobModel> job = Rxn<JobModel>();
  final formKey = GlobalKey<FormState>();
  final summaryController = TextEditingController();
  final noteController = TextEditingController();
  final RxList<EvidencePhoto> photos = <EvidencePhoto>[].obs;
  final RxBool isSubmitting = false.obs;
  final RxMap<String, String> fieldErrors = <String, String>{}.obs;

  late final String jobId;

  bool get canSubmit => job.value?.isInProgress ?? false;
  int get uploadingCount => photos.where((photo) => photo.isUploading).length;
  int get uploadedCount => photos.where((photo) => photo.key != null).length;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    jobId = args is Map ? (args['jobId']?.toString() ?? '') : '';
    load();
  }

  @override
  void onClose() {
    summaryController.dispose();
    noteController.dispose();
    super.onClose();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    if (jobId.isEmpty) throw const ApiException('This job could not be found.');
    job.value = await _jobs.get(jobId);
    return false;
  }, silent: refresh);

  Future<void> addFromCamera() async {
    if (!_hasRoom()) return;
    final file = await _picker.pick(fromCamera: true);
    if (file != null) await _addFiles([file]);
  }

  Future<void> addFromGallery() async {
    if (!_hasRoom()) return;
    final files = await _picker.pickMany(limit: maxPhotos - photos.length);
    if (files.isNotEmpty) await _addFiles(files);
  }

  bool _hasRoom() {
    if (photos.length < maxPhotos) return true;
    Helpers.showInfo('You can add up to $maxPhotos photos.');
    return false;
  }

  Future<void> _addFiles(List<XFile> files) async {
    final added = <EvidencePhoto>[];
    for (final file in files.take(maxPhotos - photos.length)) {
      added.add(
        EvidencePhoto(bytes: await file.readAsBytes(), name: file.name),
      );
    }
    photos.addAll(added);
    for (final photo in added) {
      await _upload(photo);
    }
  }

  Future<void> _upload(EvidencePhoto photo) async {
    photo
      ..isUploading = true
      ..failed = false;
    photos.refresh();
    try {
      final uploaded = await _uploads.upload(
        purpose: UploadPurpose.jobEvidence,
        bytes: photo.bytes,
        fileName: photo.name,
      );
      photo.key = uploaded.key;
    } on ApiException catch (error) {
      photo.failed = true;
      Helpers.showApiError(error);
    } finally {
      photo.isUploading = false;
      photos.refresh();
    }
  }

  void retry(EvidencePhoto photo) {
    if (photo.failed && !photo.isUploading) _upload(photo);
  }

  void removePhoto(EvidencePhoto photo) => photos.remove(photo);

  Future<void> submit() async {
    Helpers.hideKeyboard();
    fieldErrors.clear();
    if (!formKey.currentState!.validate()) return;
    if (uploadingCount > 0) {
      Helpers.showInfo('Please wait until all photos are uploaded.');
      return;
    }
    if (photos.any((photo) => photo.failed)) {
      Helpers.showError(
        'Some photos failed to upload. Tap them to retry or remove them.',
      );
      return;
    }
    isSubmitting.value = true;
    try {
      final note = noteController.text.trim();
      await _jobs.submitEvidence(
        jobId,
        summary: summaryController.text.trim(),
        note: note.isEmpty ? null : note,
        photoKeys: [for (final photo in photos) ?photo.key],
      );
      Get.back(result: true);
      Helpers.showSuccess(
        'Evidence submitted. The customer will review your work.',
      );
    } on ApiException catch (error) {
      fieldErrors
        ..clear()
        ..addAll(error.fieldErrors);
      Helpers.showApiError(error);
    } finally {
      isSubmitting.value = false;
    }
  }
}
