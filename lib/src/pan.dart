import 'validation_result.dart';

/// The entity a PAN belongs to, encoded in its fourth character.
enum PanEntityType {
  /// Individual person.
  individual('P'),

  /// Hindu Undivided Family.
  hinduUndividedFamily('H'),

  /// Company.
  company('C'),

  /// Firm or limited liability partnership.
  firm('F'),

  /// Association of persons.
  associationOfPersons('A'),

  /// Trust.
  trust('T'),

  /// Body of individuals.
  bodyOfIndividuals('B'),

  /// Local authority.
  localAuthority('L'),

  /// Artificial juridical person.
  artificialJuridicalPerson('J'),

  /// Government.
  government('G'),

  /// Krish (agricultural) entity.
  krish('K');

  const PanEntityType(this.code);

  /// The fourth character of the PAN that identifies this entity type.
  final String code;
}

final RegExp _panPattern = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]$');

/// Validates Permanent Account Numbers (PAN) issued by the Income Tax
/// Department of India.
///
/// A PAN is ten characters: five letters, four digits and a final letter.
/// The fourth letter identifies the holder's entity type and the fifth is the
/// first letter of the surname or entity name.
///
/// ```dart
/// PanValidator.isValid('ABCPD1234E'); // true
/// ```
abstract final class PanValidator {
  /// Whether [value] is a well-formed PAN.
  ///
  /// Surrounding whitespace is ignored and lowercase input is accepted.
  static bool isValid(String? value) => validate(value).isValid;

  /// Validates [value] and describes the first problem found.
  static ValidationResult validate(String? value) {
    final v = value?.trim().toUpperCase();
    if (v == null || v.isEmpty) {
      return const ValidationResult.invalid('PAN is required');
    }
    if (v.length != 10) {
      return const ValidationResult.invalid('PAN must be 10 characters');
    }
    if (!_panPattern.hasMatch(v)) {
      return const ValidationResult.invalid(
        'PAN must be 5 letters, 4 digits and a letter (e.g. ABCPD1234E)',
      );
    }
    if (entityType(v) == null) {
      return ValidationResult.invalid(
        'PAN has an unknown entity type "${v[3]}" at position 4',
      );
    }
    return const ValidationResult.valid();
  }

  /// The entity type encoded in [value], or `null` when it is not recognised.
  static PanEntityType? entityType(String? value) {
    final v = value?.trim().toUpperCase();
    if (v == null || v.length != 10) return null;
    final code = v[3];
    for (final type in PanEntityType.values) {
      if (type.code == code) return type;
    }
    return null;
  }

  /// Masks [value] for display, keeping the last four characters: `ABCPD1234E`
  /// becomes `******234E`.
  static String? mask(String? value) {
    final v = value?.trim().toUpperCase();
    if (v == null || v.length != 10) return null;
    return '${'*' * 6}${v.substring(6)}';
  }
}
