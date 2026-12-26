import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../utils/helpers.dart';

/// Opens URLs, phone calls, e-mail and maps outside the app.
class LinkService extends GetxService {
  Future<bool> openUrl(String url) => _launch(Uri.tryParse(url));

  Future<bool> call(String phone) => _launch(Uri(scheme: 'tel', path: phone.replaceAll(RegExp(r'[^0-9+]'), '')));

  Future<bool> email(String address, {String? subject}) =>
      _launch(Uri(scheme: 'mailto', path: address, query: subject == null ? null : 'subject=${Uri.encodeComponent(subject)}'));

  /// Opens the address (or coordinates) in the maps app.
  Future<bool> openMap({String? address, double? latitude, double? longitude}) {
    final query = latitude != null && longitude != null ? '$latitude,$longitude' : (address ?? '');
    if (query.isEmpty) return Future.value(false);
    return _launch(Uri.parse('https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}'));
  }

  Future<bool> _launch(Uri? uri) async {
    if (uri == null) return false;
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened) Helpers.showError(uri.scheme == 'tel' ? l10n.coreLinkPhoneFailed : l10n.coreLinkFailed);
      return opened;
    } catch (_) {
      Helpers.showError(l10n.coreLinkFailed);
      return false;
    }
  }
}
