import 'package:indian_id_validators/indian_id_validators.dart';
import 'package:test/test.dart';

void main() {
  group('GstinValidator.isValid', () {
    test('accepts GSTINs with a correct checksum', () {
      expect(GstinValidator.isValid('27AAPFU0939F1ZV'), isTrue);
      expect(GstinValidator.isValid('29AAGCB7383J1Z4'), isTrue);
      expect(GstinValidator.isValid('07AAACB2894G1ZP'), isTrue);
    });

    test('accepts lowercase and whitespace', () {
      expect(GstinValidator.isValid(' 27aapfu0939f1zv '), isTrue);
    });

    test('rejects a wrong checksum character', () {
      expect(GstinValidator.isValid('27AAPFU0939F1ZX'), isFalse);
    });

    test('rejects null, empty and wrong length', () {
      expect(GstinValidator.isValid(null), isFalse);
      expect(GstinValidator.isValid(''), isFalse);
      expect(GstinValidator.isValid('27AAPFU0939F1Z'), isFalse);
    });

    test('rejects a missing Z at position 14', () {
      expect(GstinValidator.isValid('27AAPFU0939F1AV'), isFalse);
    });

    test('rejects an unknown state code', () {
      expect(GstinValidator.isValid('00AAPFU0939F1ZV'), isFalse);
      expect(GstinValidator.isValid('45AAPFU0939F1ZV'), isFalse);
    });
  });

  group('GstinValidator.checkDigit', () {
    test('matches the published check character', () {
      expect(GstinValidator.checkDigit('27AAPFU0939F1Z'), 'V');
      expect(GstinValidator.checkDigit('29AAGCB7383J1Z'), '4');
    });

    test('throws on short or non-alphanumeric input', () {
      expect(() => GstinValidator.checkDigit('27AAP'), throwsArgumentError);
      expect(
        () => GstinValidator.checkDigit('27AAPFU0939F-Z'),
        throwsArgumentError,
      );
    });
  });

  test('GstinValidator extracts the state code and PAN', () {
    expect(GstinValidator.stateCode('27AAPFU0939F1ZV'), '27');
    expect(GstinValidator.pan('27AAPFU0939F1ZV'), 'AAPFU0939F');
    expect(GstinValidator.pan('27AAPFU0939F1ZX'), isNull);
  });

  test('GstinValidator.validate names the checksum problem', () {
    expect(
      GstinValidator.validate('27AAPFU0939F1ZX').message,
      contains('checksum'),
    );
  });
}
