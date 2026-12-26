import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/photo_picker.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/asset_model.dart';
import '../../../data/models/service_category_model.dart';
import '../../../data/repositories/asset_repository.dart';
import '../../../data/repositories/catalog_repository.dart';
import '../../../data/repositories/upload_repository.dart';

/// Add / edit an asset.
/// Route arguments (all optional): `{'asset': AssetModel}` to edit, `{'kind': 'annual_recurring' | 'dispatch'}` to preselect.
/// Pops with `true` when saved.
class AssetFormController extends GetxController {
  final AssetRepository _assets = Get.find<AssetRepository>();
  final CatalogRepository _catalog = Get.find<CatalogRepository>();
  final UploadRepository _uploads = Get.find<UploadRepository>();
  final PhotoPicker _picker = Get.find<PhotoPicker>();

  static const kindAnnual = 'annual_recurring';
  static const kindDispatch = 'dispatch';
  static const urgencies = ['low', 'medium', 'high'];
  static const maxPhotos = 10;

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final addressController = TextEditingController();

  final ViewState categoriesState = ViewState();
  final RxList<ServiceCategoryModel> categories = <ServiceCategoryModel>[].obs;
  final RxnString categoryId = RxnString();
  final RxString kind = kindAnnual.obs;
  final RxnInt month = RxnInt();
  final RxnInt day = RxnInt();
  final RxString urgency = 'medium'.obs;

  /// Photos already on the asset (display URLs + stored keys, same order).
  final RxList<String> existingImages = <String>[].obs;
  final RxList<String> existingKeys = <String>[].obs;
  final RxList<XFile> newPhotos = <XFile>[].obs;

  final RxBool isSaving = false.obs;
  final RxMap<String, String> serverErrors = <String, String>{}.obs;

  AssetModel? editing;

  bool get isEditing => editing != null;
  bool get isAnnual => kind.value == kindAnnual;
  int get photoCount => existingKeys.length + newPhotos.length;

  /// Days in the chosen month (leap year, so 29 Feb is allowed).
  int get daysInMonth =>
      month.value == null ? 31 : DateTime(2000, month.value! + 1, 0).day;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      final asset = args['asset'];
      if (asset is AssetModel) _fill(asset);
      final presetKind = args['kind'];
      if (asset is! AssetModel &&
          (presetKind == kindAnnual || presetKind == kindDispatch)) {
        kind.value = presetKind as String;
      }
    }
    loadCategories();
  }

  void _fill(AssetModel asset) {
    editing = asset;
    nameController.text = asset.name;
    descriptionController.text = asset.description ?? '';
    addressController.text = asset.address ?? '';
    categoryId.value = asset.category?.id;
    kind.value = asset.isDispatch ? kindDispatch : kindAnnual;
    month.value = asset.month;
    day.value = asset.day;
    urgency.value = urgencies.contains(asset.urgency)
        ? asset.urgency
        : 'medium';
    existingKeys.assignAll(asset.imageKeys);
    // Only pair URLs with keys when both lists line up.
    existingImages.assignAll(
      asset.images.length == asset.imageKeys.length
          ? asset.images
          : asset.imageKeys.map((_) => ''),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    super.onClose();
  }

  Future<void> loadCategories() => categoriesState.run(() async {
    final result = await _catalog.categories();
    categories.assignAll(
      result.where(
        (category) => category.isActive || category.id == categoryId.value,
      ),
    );
    return false;
  });

  // Validators
  String? validateName(String? value) => (value == null || value.trim().isEmpty)
      ? l10n.plannerAssetNameRequired
      : null;
  String? validateCategory(ServiceCategoryModel? value) =>
      value == null ? l10n.plannerChooseCategory : null;
  String? validateMonth(int? value) =>
      isAnnual && value == null ? l10n.plannerChooseMonth : null;
  String? validateDay(int? value) =>
      isAnnual && value == null ? l10n.plannerChooseDay : null;

  void setKind(String value) => kind.value = value;

  void setMonth(int? value) {
    month.value = value;
    if (day.value != null && day.value! > daysInMonth) day.value = null;
  }

  Future<void> addPhotos() async {
    final remaining = maxPhotos - photoCount;
    if (remaining <= 0) {
      Helpers.showInfo(l10n.plannerMaxPhotos(maxPhotos));
      return;
    }
    final picked = await _picker.pickMany(limit: remaining);
    newPhotos.addAll(picked.take(remaining));
  }

  void removeExisting(int index) {
    existingKeys.removeAt(index);
    existingImages.removeAt(index);
  }

  void removeNew(int index) => newPhotos.removeAt(index);

  Future<void> save() async {
    Helpers.hideKeyboard();
    serverErrors.clear();
    if (!formKey.currentState!.validate()) return;
    isSaving.value = true;
    try {
      final keys = [...existingKeys];
      for (final photo in newPhotos) {
        final uploaded = await _uploads.upload(
          purpose: UploadPurpose.assetImage,
          bytes: await photo.readAsBytes(),
          fileName: photo.name,
        );
        keys.add(uploaded.key);
      }
      final draft = AssetDraft(
        name: nameController.text.trim(),
        kind: kind.value,
        urgency: urgency.value,
        categoryId: categoryId.value,
        month: isAnnual ? month.value : null,
        day: isAnnual ? day.value : null,
        description: descriptionController.text.trim(),
        address: addressController.text.trim(),
        imageKeys: keys,
      );
      if (isEditing) {
        await _assets.update(editing!.id, draft);
      } else {
        await _assets.create(draft);
      }
      Get.back(result: true);
      Helpers.showSuccess(
        isEditing ? l10n.plannerAssetUpdated : l10n.plannerAssetAdded,
      );
    } on ApiException catch (error) {
      for (final field in ['name', 'description', 'address']) {
        final message = error.fieldError(field);
        if (message != null) serverErrors[field] = message;
      }
      Helpers.showApiError(error);
    } finally {
      isSaving.value = false;
    }
  }
}
