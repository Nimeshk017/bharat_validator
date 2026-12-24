import 'package:indian_id_validators/indian_id_validators.dart';
import 'package:test/test.dart';

void main() {
  group('PanValidator.isValid', () {
    test('accepts a well-formed PAN', () {
      expect(PanValidator.isValid('ABCPD1234E'), isTrue);
    });

    test('accepts lowercase and surrounding whitespace', () {
      expect(PanValidator.isValid('  abcpd1234e '), isTrue);
    });

    test('rejects null and empty', () {
      expect(PanValidator.isValid(null), isFalse);
      expect(PanValidator.isValid('   '), isFalse);
    });

    test('rejects wrong length', () {
      expect(PanValidator.isValid('ABCPD1234'), isFalse);
      expect(PanValidator.isValid('ABCPD1234EF'), isFalse);
    });

    test('rejects a wrong character layout', () {
      expect(PanValidator.isValid('ABC1D1234E'), isFalse);
      expect(PanValidator.isValid('ABCPD12E4E'), isFalse);
      expect(PanValidator.isValid('ABCPD12345'), isFalse);
    });

    test('rejects an unknown entity-type character', () {
      expect(PanValidator.isValid('ABCZD1234E'), isFalse);
    });

    test('rejects separators inside the value', () {
      expect(PanValidator.isValid('ABCPD-1234E'), isFalse);
    });
  });

  group('PanValidator.validate', () {
    test('explains a length problem', () {
      expect(PanValidator.validate('ABC').message, contains('10 characters'));
    });

    test('names the bad entity-type character', () {
      expect(PanValidator.validate('ABCZD1234E').message, contains('"Z"'));
    });

    test('returns a null message when valid', () {
      expect(PanValidator.validate('ABCPD1234E').message, isNull);
    });
  });

  group('PanValidator.entityType', () {
    test('reads each known code', () {
      expect(PanValidator.entityType('ABCPD1234E'), PanEntityType.individual);
      expect(PanValidator.entityType('ABCCD1234E'), PanEntityType.company);
      expect(PanValidator.entityType('ABCHD1234E'),
          PanEntityType.hinduUndividedFamily);
      expect(PanValidator.entityType('ABCFD1234E'), PanEntityType.firm);
    });

    test('returns null for an unknown code or bad length', () {
      expect(PanValidator.entityType('ABCZD1234E'), isNull);
      expect(PanValidator.entityType('ABC'), isNull);
      expect(PanValidator.entityType(null), isNull);
    });
  });

  group('PanValidator.mask', () {
    test('keeps the last four characters', () {
      expect(PanValidator.mask('ABCPD1234E'), '******234E');
    });

    test('returns null for the wrong length', () {
      expect(PanValidator.mask('ABC'), isNull);
    });
  });
}
