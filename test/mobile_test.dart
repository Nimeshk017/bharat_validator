import 'package:indian_id_validators/indian_id_validators.dart';
import 'package:test/test.dart';

void main() {
  group('MobileValidator.isValid', () {
    test('accepts plain and prefixed numbers', () {
      expect(MobileValidator.isValid('9876543210'), isTrue);
      expect(MobileValidator.isValid('+91 98765 43210'), isTrue);
      expect(MobileValidator.isValid('919876543210'), isTrue);
      expect(MobileValidator.isValid('09876543210'), isTrue);
      expect(MobileValidator.isValid('98765-43210'), isTrue);
    });

    test('rejects numbers starting below 6', () {
      expect(MobileValidator.isValid('5876543210'), isFalse);
      expect(MobileValidator.isValid('1234567890'), isFalse);
    });

    test('rejects wrong digit counts', () {
      expect(MobileValidator.isValid('98765432'), isFalse);
      expect(MobileValidator.isValid('98765432101'), isFalse);
      expect(MobileValidator.isValid(null), isFalse);
      expect(MobileValidator.isValid(''), isFalse);
    });
  });

  test('MobileValidator.normalize strips prefixes and formatting', () {
    expect(MobileValidator.normalize('+91 98765 43210'), '9876543210');
    expect(MobileValidator.normalize('09876543210'), '9876543210');
    expect(MobileValidator.normalize('123'), isNull);
  });

  test('MobileValidator.mask hides the middle digits', () {
    expect(MobileValidator.mask('+919876543210'), '98****3210');
    expect(MobileValidator.mask('123'), isNull);
  });
}
