/// Validators for Indian identifiers — PAN, GSTIN, IFSC, UPI, Aadhaar and
/// mobile numbers.
///
/// Every validator exposes `isValid` for a quick boolean check and `validate`
/// for a `ValidationResult` whose `message` can be returned straight from a
/// Flutter `FormField.validator`.
///
/// ```dart
/// import 'package:indian_id_validators/indian_id_validators.dart';
///
/// void main() {
///   print(PanValidator.isValid('ABCPD1234E')); // true
///   print(GstinValidator.validate('27AAPFU0939F1ZX').message);
/// }
/// ```
library;

export 'src/aadhaar.dart';
export 'src/gstin.dart';
export 'src/ifsc.dart';
export 'src/mobile.dart';
export 'src/pan.dart';
export 'src/upi.dart';
export 'src/validation_result.dart';
export 'src/verhoeff.dart' show verhoeffCheckDigit, verhoeffIsValid;
