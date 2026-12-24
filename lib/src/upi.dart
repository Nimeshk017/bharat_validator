import 'validation_result.dart';

final RegExp _upiPattern =
    RegExp(r'^[a-zA-Z0-9][a-zA-Z0-9._-]{1,255}@[a-zA-Z]{2,64}$');

/// Validates UPI Virtual Payment Addresses (VPA), such as `name@okhdfcbank`.
///
/// The handle after `@` is the payment service provider. This checks the
/// address's form only; it does not confirm the account exists.
///
/// ```dart
/// UpiValidator.isValid('nimesh@okhdfcbank'); // true
/// ```
abstract final class UpiValidator {
  /// Whether [value] is a well-formed VPA.
  static bool isValid(String? value) => validate(value).isValid;

  /// Validates [value] and describes the first problem found.
  static ValidationResult validate(String? value) {
    final v = value?.trim();
    if (v == null || v.isEmpty) {
      return const ValidationResult.invalid('UPI ID is required');
    }
    if (!v.contains('@')) {
      return const ValidationResult.invalid(
        'UPI ID must contain @ (e.g. name@okhdfcbank)',
      );
    }
    if ('@'.allMatches(v).length > 1) {
      return const ValidationResult.invalid('UPI ID must contain one @');
    }
    if (!_upiPattern.hasMatch(v)) {
      return const ValidationResult.invalid(
        'UPI ID is malformed (e.g. name@okhdfcbank)',
      );
    }
    return const ValidationResult.valid();
  }

  /// The payment service provider handle of [value] (the part after `@`), or
  /// `null` when it is not valid.
  static String? handle(String? value) =>
      isValid(value) ? value!.trim().split('@').last.toLowerCase() : null;
}
