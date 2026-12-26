import '../l10n/l10n.dart';

/// Shared form validators (return an error message or null).
class Validators {
  Validators._();

  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  /// [label] is the (translated) field name: "Title is required".
  static String? required(String? value, [String? label]) {
    if (value != null && value.trim().isNotEmpty) return null;
    return label == null ? l10n.coreFieldRequired : l10n.coreValidationLabelRequired(label);
  }

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return l10n.coreValidationEmailRequired;
    if (!_email.hasMatch(text)) return l10n.coreValidationEmailInvalid;
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return l10n.coreValidationPasswordRequired;
    if (text.length < 8) return l10n.coreValidationMinChars(8);
    if (text.length > 128) return l10n.coreValidationMaxChars(128);
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) return l10n.coreValidationConfirmPassword;
    if (value != password) return l10n.coreValidationPasswordsMismatch;
    return null;
  }

  static String? fullName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return l10n.coreValidationFullNameRequired;
    if (text.length < 2) return l10n.coreValidationFullNameShort;
    if (text.length > 120) return l10n.coreValidationMaxChars(120);
    return null;
  }

  /// Belgian / EU VAT, e.g. BE0123456789 or BE 0876.543.210.
  static String? vat(String? value) {
    final text = (value ?? '').replaceAll(RegExp(r'[\s.\-]'), '').toUpperCase();
    if (text.isEmpty) return l10n.coreValidationVatRequired;
    if (!RegExp(r'^[A-Z]{2}[0-9A-Z]{6,14}$').hasMatch(text)) return l10n.coreValidationVatInvalid;
    return null;
  }

  static String? phone(String? value, {bool isRequired = false}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return isRequired ? l10n.coreValidationPhoneRequired : null;
    if (!RegExp(r'^\+?[0-9 ()\-]{6,20}$').hasMatch(text)) return l10n.coreValidationPhoneInvalid;
    return null;
  }

  /// [label] is the (translated) field name; defaults to "Value".
  static String? number(String? value, {String? label, double min = 0, double? max, bool isRequired = true}) {
    final name = label ?? l10n.coreValidationValue;
    final text = value?.trim().replaceAll(',', '.') ?? '';
    if (text.isEmpty) return isRequired ? l10n.coreValidationLabelRequired(name) : null;
    final parsed = double.tryParse(text);
    if (parsed == null) return l10n.coreValidationNumberInvalid;
    if (parsed < min) return l10n.coreValidationMin(name, min.toStringAsFixed(min % 1 == 0 ? 0 : 2));
    if (max != null && parsed > max) return l10n.coreValidationMax(name, max.toStringAsFixed(max % 1 == 0 ? 0 : 2));
    return null;
  }

  static String? otp(String? value) =>
      RegExp(r'^\d{6}$').hasMatch(value?.trim() ?? '') ? null : l10n.coreValidationOtp;

  /// Parses user input like "12,5" → 12.5.
  static double? parseNumber(String? value) => double.tryParse((value ?? '').trim().replaceAll(',', '.'));
}
