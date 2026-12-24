import 'validation_result.dart';

final RegExp _nonDigits = RegExp(r'\D');

/// Validates Indian mobile numbers.
///
/// Accepts an optional `+91`, `91` or `0` prefix and any spacing or dashes;
/// the ten significant digits must start with 6, 7, 8 or 9.
///
/// ```dart
/// MobileValidator.isValid('+91 98765 43210'); // true
/// ```
abstract final class MobileValidator {
  /// Whether [value] is a usable Indian mobile number.
  static bool isValid(String? value) => validate(value).isValid;

  /// Validates [value] and describes the first problem found.
  static ValidationResult validate(String? value) {
    final digits = normalize(value);
    if (value == null || value.trim().isEmpty) {
      return const ValidationResult.invalid('Mobile number is required');
    }
    if (digits == null) {
      return const ValidationResult.invalid(
        'Mobile number must be 10 digits, optionally prefixed with +91',
      );
    }
    if (!RegExp(r'^[6-9]').hasMatch(digits)) {
      return const ValidationResult.invalid(
        'Indian mobile numbers start with 6, 7, 8 or 9',
      );
    }
    return const ValidationResult.valid();
  }

  /// Strips formatting and any country or trunk prefix from [value], returning
  /// the ten significant digits, or `null` when that is not possible.
  static String? normalize(String? value) {
    if (value == null) return null;
    var digits = value.replaceAll(_nonDigits, '');
    if (digits.length == 12 && digits.startsWith('91')) {
      digits = digits.substring(2);
    } else if (digits.length == 11 && digits.startsWith('0')) {
      digits = digits.substring(1);
    }
    return digits.length == 10 ? digits : null;
  }

  /// Masks [value] for display: `9876543210` becomes `98****3210`.
  static String? mask(String? value) {
    final digits = normalize(value);
    if (digits == null) return null;
    return '${digits.substring(0, 2)}****${digits.substring(6)}';
  }
}
