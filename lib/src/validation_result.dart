/// The outcome of validating a single value.
///
/// A result is either [ValidationResult.valid] or a failure carrying a
/// human-readable [message] describing what is wrong.
class ValidationResult {
  /// Creates a successful result.
  const ValidationResult.valid()
      : isValid = true,
        message = null;

  /// Creates a failed result described by [message].
  const ValidationResult.invalid(String this.message) : isValid = false;

  /// Whether the value passed validation.
  final bool isValid;

  /// Why validation failed, or `null` when [isValid] is `true`.
  ///
  /// Suitable for returning directly from a Flutter `FormField.validator`.
  final String? message;

  @override
  String toString() => isValid
      ? 'ValidationResult.valid()'
      : 'ValidationResult.invalid($message)';
}
