import 'validation_result.dart';

const String _alphabet = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';

final RegExp _gstinPattern =
    RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z][1-9A-Z]Z[0-9A-Z]$');

/// State codes 01–38 plus 97 (Other Territory) and 99 (Centre Jurisdiction).
bool _isKnownStateCode(String code) {
  final n = int.tryParse(code);
  if (n == null) return false;
  return (n >= 1 && n <= 38) || n == 97 || n == 99;
}

/// Validates Goods and Services Tax Identification Numbers (GSTIN).
///
/// A GSTIN is fifteen characters: a two-digit state code, the holder's PAN,
/// an entity number, a literal `Z`, and a base-36 checksum character.
///
/// ```dart
/// GstinValidator.isValid('27AAPFU0939F1ZV'); // true
/// ```
abstract final class GstinValidator {
  /// Whether [value] is a well-formed GSTIN with a correct checksum.
  static bool isValid(String? value) => validate(value).isValid;

  /// Validates [value] and describes the first problem found.
  static ValidationResult validate(String? value) {
    final v = value?.trim().toUpperCase();
    if (v == null || v.isEmpty) {
      return const ValidationResult.invalid('GSTIN is required');
    }
    if (v.length != 15) {
      return const ValidationResult.invalid('GSTIN must be 15 characters');
    }
    if (!_gstinPattern.hasMatch(v)) {
      return const ValidationResult.invalid(
        'GSTIN is malformed (e.g. 27AAPFU0939F1ZV)',
      );
    }
    if (!_isKnownStateCode(v.substring(0, 2))) {
      return ValidationResult.invalid(
        'GSTIN has an unknown state code "${v.substring(0, 2)}"',
      );
    }
    if (v[14] != checkDigit(v)) {
      return const ValidationResult.invalid(
        'GSTIN failed its checksum — check for a typo',
      );
    }
    return const ValidationResult.valid();
  }

  /// Computes the base-36 check character for the first 14 characters of
  /// [value].
  ///
  /// Throws an [ArgumentError] when [value] is shorter than 14 characters or
  /// contains characters outside `0-9A-Z`.
  static String checkDigit(String value) {
    final v = value.trim().toUpperCase();
    if (v.length < 14) {
      throw ArgumentError.value(value, 'value', 'needs at least 14 characters');
    }
    var sum = 0;
    for (var i = 0; i < 14; i++) {
      final digit = _alphabet.indexOf(v[i]);
      if (digit < 0) {
        throw ArgumentError.value(value, 'value', 'contains "${v[i]}"');
      }
      final product = digit * (i.isEven ? 1 : 2);
      sum += (product ~/ 36) + (product % 36);
    }
    return _alphabet[(36 - (sum % 36)) % 36];
  }

  /// The two-digit state code of [value], or `null` when it is not valid.
  static String? stateCode(String? value) =>
      isValid(value) ? value!.trim().substring(0, 2) : null;

  /// The PAN embedded in [value], or `null` when it is not valid.
  static String? pan(String? value) =>
      isValid(value) ? value!.trim().toUpperCase().substring(2, 12) : null;
}
