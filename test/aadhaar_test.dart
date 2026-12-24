import 'package:indian_id_validators/indian_id_validators.dart';
import 'package:test/test.dart';

void main() {
  // Synthetic numbers with correct Verhoeff check digits; none are issued.
  const valid = <String>[
    '234567890124',
    '999888777669',
    '345678901238',
    '876543210988',
  ];

  group('AadhaarValidator.isValid', () {
    test('accepts numbers with a correct checksum', () {
      for (final number in valid) {
        expect(AadhaarValidator.isValid(number), isTrue, reason: number);
      }
    });

    test('ignores spaces and dashes', () {
      expect(AadhaarValidator.isValid('2345 6789 0124'), isTrue);
      expect(AadhaarValidator.isValid('2345-6789-0124'), isTrue);
    });

    test('rejects a transposed digit', () {
      expect(AadhaarValidator.isValid('234567890214'), isFalse);
    });

    test('rejects numbers starting with 0 or 1', () {
      expect(AadhaarValidator.isValid('034567890124'), isFalse);
      expect(AadhaarValidator.isValid('134567890124'), isFalse);
    });

    test('rejects null, empty and wrong length', () {
      expect(AadhaarValidator.isValid(null), isFalse);
      expect(AadhaarValidator.isValid('  '), isFalse);
      expect(AadhaarValidator.isValid('23456789012'), isFalse);
      expect(AadhaarValidator.isValid('2345678901234'), isFalse);
    });
  });

  test('AadhaarValidator.format groups in fours', () {
    expect(AadhaarValidator.format('234567890124'), '2345 6789 0124');
    expect(AadhaarValidator.format('123'), isNull);
  });

  test('AadhaarValidator.mask keeps the last four digits', () {
    expect(AadhaarValidator.mask('2345 6789 0124'), 'XXXX XXXX 0124');
    expect(AadhaarValidator.mask('123'), isNull);
  });

  group('Verhoeff', () {
    test('check digit closes the checksum', () {
      final digits = '23456789012'.split('').map(int.parse).toList();
      final cd = verhoeffCheckDigit(digits);
      expect(verhoeffIsValid(<int>[...digits, cd]), isTrue);
    });

    test('catches every single-digit error', () {
      const number = '234567890124';
      for (var i = 0; i < number.length; i++) {
        for (var d = 0; d <= 9; d++) {
          if (int.parse(number[i]) == d) continue;
          final mutated = number.replaceRange(i, i + 1, '$d');
          final digits = mutated.split('').map(int.parse).toList();
          expect(verhoeffIsValid(digits), isFalse, reason: mutated);
        }
      }
    });

    test('catches adjacent transpositions', () {
      const number = '234567890124';
      for (var i = 0; i < number.length - 1; i++) {
        if (number[i] == number[i + 1]) continue;
        final swapped =
            number.replaceRange(i, i + 2, number[i + 1] + number[i]);
        final digits = swapped.split('').map(int.parse).toList();
        expect(verhoeffIsValid(digits), isFalse, reason: swapped);
      }
    });
  });
}
