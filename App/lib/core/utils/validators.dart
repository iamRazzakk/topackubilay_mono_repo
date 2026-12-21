/// Shared form validators (return an error message or null).
class Validators {
  Validators._();

  static final RegExp _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  static String? required(String? value, [String label = 'This field']) =>
      (value == null || value.trim().isEmpty) ? '$label is required' : null;

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email is required';
    if (!_email.hasMatch(text)) return 'Enter a valid email address';
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Password is required';
    if (text.length < 8) return 'Use at least 8 characters';
    if (text.length > 128) return 'Use at most 128 characters';
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) return 'Confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }

  static String? fullName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Full name is required';
    if (text.length < 2) return 'Enter your full name';
    if (text.length > 120) return 'Use at most 120 characters';
    return null;
  }

  /// Belgian / EU VAT, e.g. BE0123456789 or BE 0876.543.210.
  static String? vat(String? value) {
    final text = (value ?? '').replaceAll(RegExp(r'[\s.\-]'), '').toUpperCase();
    if (text.isEmpty) return 'Corporate VAT is required';
    if (!RegExp(r'^[A-Z]{2}[0-9A-Z]{6,14}$').hasMatch(text)) return 'Enter a valid VAT number, e.g. BE0123456789';
    return null;
  }

  static String? phone(String? value, {bool isRequired = false}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return isRequired ? 'Phone number is required' : null;
    if (!RegExp(r'^\+?[0-9 ()\-]{6,20}$').hasMatch(text)) return 'Enter a valid phone number';
    return null;
  }

  static String? number(String? value, {String label = 'Value', double min = 0, double? max, bool isRequired = true}) {
    final text = value?.trim().replaceAll(',', '.') ?? '';
    if (text.isEmpty) return isRequired ? '$label is required' : null;
    final parsed = double.tryParse(text);
    if (parsed == null) return 'Enter a number';
    if (parsed < min) return '$label must be at least ${min.toStringAsFixed(min % 1 == 0 ? 0 : 2)}';
    if (max != null && parsed > max) return '$label must be at most ${max.toStringAsFixed(max % 1 == 0 ? 0 : 2)}';
    return null;
  }

  static String? otp(String? value) =>
      RegExp(r'^\d{6}$').hasMatch(value?.trim() ?? '') ? null : 'Enter the 6-digit code';

  /// Parses user input like "12,5" → 12.5.
  static double? parseNumber(String? value) => double.tryParse((value ?? '').trim().replaceAll(',', '.'));
}
