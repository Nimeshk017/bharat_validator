import 'package:indian_id_validators/indian_id_validators.dart';
import 'package:test/test.dart';

void main() {
  group('IfscValidator.isValid', () {
    test('accepts well-formed codes', () {
      expect(IfscValidator.isValid('HDFC0001234'), isTrue);
      expect(IfscValidator.isValid('SBIN0ABC123'), isTrue);
      expect(IfscValidator.isValid('icic0000123'), isTrue);
    });

    test('rejects null, empty and wrong length', () {
      expect(IfscValidator.isValid(null), isFalse);
      expect(IfscValidator.isValid(''), isFalse);
      expect(IfscValidator.isValid('HDFC000123'), isFalse);
    });

    test('rejects a non-zero fifth character', () {
      expect(IfscValidator.isValid('HDFC1001234'), isFalse);
    });

    test('rejects digits in the bank code', () {
      expect(IfscValidator.isValid('HD1C0001234'), isFalse);
    });
  });

  test('IfscValidator splits bank and branch codes', () {
    expect(IfscValidator.bankCode('hdfc0001234'), 'HDFC');
    expect(IfscValidator.branchCode('hdfc0001234'), '001234');
    expect(IfscValidator.bankCode('nope'), isNull);
  });

  test('IfscValidator.validate explains the format', () {
    expect(
        IfscValidator.validate('HDFC1001234').message, contains('HDFC0001234'));
  });
}
