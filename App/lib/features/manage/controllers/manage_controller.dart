import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/service_category_model.dart';
import '../../../data/models/technician_profile_model.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/repositories/technician_repository.dart';
import '../../../data/repositories/upload_repository.dart';

/// Technician operations: hours, dispatch zone, categories, services, verification.
/// Bottom tab: reads no route arguments.
class ManageController extends GetxController {
  ManageController(this._technicians, this._catalog, this._uploads);

  final TechnicianRepository _technicians;
  final CatalogRepository _catalog;
  final UploadRepository _uploads;

  final ViewState state = ViewState();
  final Rxn<TechnicianMe> me = Rxn<TechnicianMe>();

  // Operations
  final RxString openHour = '08:00'.obs;
  final RxString closeHour = '18:00'.obs;
  final RxDouble dispatchZoneKm = 30.0.obs;
  final RxBool routeOpportunities = true.obs;
  final RxBool isSavingHours = false.obs;
  final RxBool isSavingZone = false.obs;
  final RxBool isSavingRoute = false.obs;

  // Categories
  final RxList<ServiceCategoryModel> allCategories =
      <ServiceCategoryModel>[].obs;
  final RxSet<String> selectedCategoryIds = <String>{}.obs;
  final RxBool isSavingCategories = false.obs;

  // Services
  final RxList<TechnicianService> services = <TechnicianService>[].obs;
  final RxnString deletingServiceId = RxnString();

  // Verification
  final vatController = TextEditingController();
  final RxnString cbeDocumentName = RxnString();
  final RxBool isSavingVat = false.obs;
  final RxBool isUploadingCbe = false.obs;

  TechnicianProfile? get profile => me.value?.profile;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  @override
  void onClose() {
    vatController.dispose();
    super.onClose();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    final result = await _technicians.me();
    if (allCategories.isEmpty || refresh) {
      allCategories.assignAll(
        (await _catalog.categories()).where((category) => category.isActive),
      );
    }
    _apply(result);
    return false;
  }, silent: refresh);

  void _apply(TechnicianMe result) {
    me.value = result;
    final p = result.profile;
    openHour.value = p.openHour;
    closeHour.value = p.closeHour;
    dispatchZoneKm.value = p.dispatchZoneKm.clamp(1, 300).toDouble();
    routeOpportunities.value = p.routeOpportunitiesEnabled;
    selectedCategoryIds
      ..clear()
      ..addAll(p.categories.map((category) => category.id));
    services.assignAll(p.services);
    vatController.text = p.vatNumber ?? '';
    cbeDocumentName.value = p.cbeDocumentName;
  }

  // ---- Working hours ----

  TimeOfDay parseTime(String value) {
    final parts = value.split(':');
    final hour = int.tryParse(parts.first) ?? 8;
    final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
    return TimeOfDay(hour: hour.clamp(0, 23), minute: minute.clamp(0, 59));
  }

  String formatTime(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  void setOpenHour(TimeOfDay time) => openHour.value = formatTime(time);

  void setCloseHour(TimeOfDay time) => closeHour.value = formatTime(time);

  Future<void> saveHours() async {
    final open = parseTime(openHour.value);
    final close = parseTime(closeHour.value);
    if (open.hour * 60 + open.minute >= close.hour * 60 + close.minute) {
      Helpers.showError(l10n.manageHoursInvalid);
      return;
    }
    await _save(
      isSavingHours,
      () => _technicians.updateOperations(
        openHour: openHour.value,
        closeHour: closeHour.value,
      ),
      l10n.manageHoursSaved,
    );
  }

  // ---- Dispatch zone / route ----

  void setDispatchZone(double value) =>
      dispatchZoneKm.value = value.roundToDouble();

  Future<void> saveZone() => _save(
    isSavingZone,
    () => _technicians.updateOperations(dispatchZoneKm: dispatchZoneKm.value),
    l10n.manageZoneSaved,
  );

  Future<void> saveRoute() => _save(
    isSavingRoute,
    () => _technicians.updateOperations(
      routeOpportunitiesEnabled: routeOpportunities.value,
    ),
    l10n.manageRouteSaved,
  );

  // ---- Categories ----

  void toggleCategory(String id, bool selected) =>
      selected ? selectedCategoryIds.add(id) : selectedCategoryIds.remove(id);

  Future<void> saveCategories() async {
    if (selectedCategoryIds.isEmpty) {
      Helpers.showError(l10n.manageSelectCategory);
      return;
    }
    await _save(
      isSavingCategories,
      () => _technicians.setCategories(selectedCategoryIds.toList()),
      l10n.manageCategoriesSaved,
    );
  }

  // ---- Services ----

  /// Adds or updates a service. Returns true on success (the sheet closes).
  Future<bool> saveService({
    TechnicianService? existing,
    required String name,
    required double price,
    required String level,
  }) async {
    try {
      if (existing == null) {
        await _technicians.addService(name: name, price: price, level: level);
      } else {
        await _technicians.updateService(
          existing.id,
          name: name,
          price: price,
          level: level,
        );
      }
      Helpers.showSuccess(
        existing == null ? l10n.manageServiceAdded : l10n.manageServiceUpdated,
      );
      await load(refresh: true);
      return true;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
      return false;
    }
  }

  Future<void> removeService(TechnicianService service) async {
    deletingServiceId.value = service.id;
    try {
      await _technicians.removeService(service.id);
      Helpers.showSuccess(l10n.manageServiceRemoved);
      await load(refresh: true);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      deletingServiceId.value = null;
    }
  }

  // ---- Verification ----

  Future<void> saveVat() async {
    final vat = vatController.text.trim();
    if (vat.isEmpty) {
      Helpers.showError(l10n.manageVatRequired);
      return;
    }
    await _save(
      isSavingVat,
      () => _technicians.updateVerification(vatNumber: vat),
      l10n.manageVatSaved,
    );
  }

  Future<void> uploadCbe() async {
    if (isUploadingCbe.value) return;
    final List<PlatformFile> files;
    try {
      files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
    } catch (_) {
      Helpers.showError(l10n.manageFilePickerError);
      return;
    }
    if (files.isEmpty) return;
    final file = files.first;
    isUploadingCbe.value = true;
    try {
      final bytes = await file.xFile.readAsBytes();
      final uploaded = await _uploads.upload(
        purpose: UploadPurpose.cbeDocument,
        bytes: bytes,
        fileName: file.name,
      );
      await _technicians.updateVerification(
        cbeDocumentKey: uploaded.key,
        cbeDocumentName: uploaded.name,
      );
      cbeDocumentName.value = uploaded.name;
      Helpers.showSuccess(l10n.manageCbeUploaded);
      await load(refresh: true);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } catch (_) {
      Helpers.showError(l10n.manageFileReadError);
    } finally {
      isUploadingCbe.value = false;
    }
  }

  Future<void> _save(
    RxBool flag,
    Future<void> Function() task,
    String message,
  ) async {
    if (flag.value) return;
    flag.value = true;
    try {
      await task();
      Helpers.showSuccess(message);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      flag.value = false;
    }
  }
}
