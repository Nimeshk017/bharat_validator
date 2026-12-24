import 'validation_result.dart';
import 'verhoeff.dart';

final RegExp _nonDigits = RegExp(r'\D');

/// Validates Aadhaar numbers issued by UIDAI.
///
/// An Aadhaar number is twelve digits, must not start with 0 or 1, and its
/// last digit is a Verhoeff checksum over the preceding eleven.
///
/// This checks the number's form only. It cannot tell you whether the number
/// has actually been issued — only UIDAI can.
///
/// ```dart
/// AadhaarValidator.isValid('2345 6789 0123');
/// ```
abstract final class AadhaarValidator {
  /// Whether [value] is a well-formed Aadhaar number.
  ///
  /// Spaces and dashes are ignored.
  static bool isValid(String? value) => validate(value).isValid;

  /// Validates [value] and describes the first problem found.
  static ValidationResult validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return const ValidationResult.invalid('Aadhaar number is required');
    }
    final digits = value.replaceAll(_nonDigits, '');
    if (digits.length != 12) {
      return const ValidationResult.invalid('Aadhaar number must be 12 digits');
    }
    if (digits.startsWith('0') || digits.startsWith('1')) {
      return const ValidationResult.invalid(
        'Aadhaar number cannot start with 0 or 1',
      );
    }
    final parsed = digits.split('').map(int.parse).toList(growable: false);
    if (!verhoeffIsValid(parsed)) {
      return const ValidationResult.invalid(
        'Aadhaar number failed its checksum — check for a typo',
      );
    }
    return const ValidationResult.valid();
  }

  /// Formats [value] in UIDAI's `XXXX XXXX XXXX` grouping, or returns `null`
  /// when it is not twelve digits.
  static String? format(String? value) {
    final digits = value?.replaceAll(_nonDigits, '');
    if (digits == null || digits.length != 12) return null;
    return '${digits.substring(0, 4)} ${digits.substring(4, 8)} '
        '${digits.substring(8)}';
  }

  /// Masks [value] for display, keeping the last four digits:
  /// `XXXX XXXX 0123`.
  static String? mask(String? value) {
    final digits = value?.replaceAll(_nonDigits, '');
    if (digits == null || digits.length != 12) return null;
    return 'XXXX XXXX ${digits.substring(8)}';
  }
}
