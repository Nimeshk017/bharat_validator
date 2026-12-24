import 'validation_result.dart';

final RegExp _ifscPattern = RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$');

/// Validates Indian Financial System Codes (IFSC) used for NEFT, RTGS and
/// IMPS transfers.
///
/// An IFSC is eleven characters: a four-letter bank code, a reserved `0`, and
/// a six-character branch code.
///
/// ```dart
/// IfscValidator.isValid('HDFC0001234'); // true
/// ```
abstract final class IfscValidator {
  /// Whether [value] is a well-formed IFSC.
  static bool isValid(String? value) => validate(value).isValid;

  /// Validates [value] and describes the first problem found.
  static ValidationResult validate(String? value) {
    final v = value?.trim().toUpperCase();
    if (v == null || v.isEmpty) {
      return const ValidationResult.invalid('IFSC is required');
    }
    if (v.length != 11) {
      return const ValidationResult.invalid('IFSC must be 11 characters');
    }
    if (!_ifscPattern.hasMatch(v)) {
      return const ValidationResult.invalid(
        'IFSC must be 4 letters, a 0, then 6 letters or digits '
        '(e.g. HDFC0001234)',
      );
    }
    return const ValidationResult.valid();
  }

  /// The four-letter bank code of [value], or `null` when it is not valid.
  static String? bankCode(String? value) =>
      isValid(value) ? value!.trim().toUpperCase().substring(0, 4) : null;

  /// The six-character branch code of [value], or `null` when it is not valid.
  static String? branchCode(String? value) =>
      isValid(value) ? value!.trim().toUpperCase().substring(5) : null;
}
