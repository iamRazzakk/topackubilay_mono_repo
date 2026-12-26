import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../l10n/l10n.dart';
import '../utils/helpers.dart';

/// Camera / gallery picks, resized for upload. Returns null when the user cancels.
class PhotoPicker {
  PhotoPicker({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  static const double _maxSide = 1600;
  static const int _quality = 80;

  Future<XFile?> pick({bool fromCamera = false}) async {
    try {
      return await _picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: _maxSide,
        maxHeight: _maxSide,
        imageQuality: _quality,
      );
    } on PlatformException catch (error) {
      _explain(error, fromCamera: fromCamera);
      return null;
    }
  }

  Future<List<XFile>> pickMany({int limit = 6}) async {
    try {
      final files = await _picker.pickMultiImage(maxWidth: _maxSide, maxHeight: _maxSide, imageQuality: _quality, limit: limit);
      return files.take(limit).toList();
    } on PlatformException catch (error) {
      _explain(error, fromCamera: false);
      return const [];
    }
  }

  void _explain(PlatformException error, {required bool fromCamera}) {
    final denied = error.code.contains('denied') || error.code.contains('access');
    Helpers.showError(switch ((denied, fromCamera)) {
      (true, true) => l10n.corePhotoCameraDenied,
      (true, false) => l10n.corePhotoGalleryDenied,
      (false, true) => l10n.corePhotoCameraFailed,
      (false, false) => l10n.corePhotoGalleryFailed,
    });
  }
}
