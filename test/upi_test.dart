import 'package:indian_id_validators/indian_id_validators.dart';
import 'package:test/test.dart';

void main() {
  group('UpiValidator.isValid', () {
    test('accepts common VPAs', () {
      expect(UpiValidator.isValid('nimesh@okhdfcbank'), isTrue);
      expect(UpiValidator.isValid('nimesh.surani@ybl'), isTrue);
      expect(UpiValidator.isValid('nimesh-1@paytm'), isTrue);
      expect(UpiValidator.isValid('9876543210@upi'), isTrue);
    });

    test('rejects a missing or repeated @', () {
      expect(UpiValidator.isValid('nimesh.okhdfcbank'), isFalse);
      expect(UpiValidator.isValid('nimesh@ok@bank'), isFalse);
    });

    test('rejects an empty or non-alphabetic handle', () {
      expect(UpiValidator.isValid('nimesh@'), isFalse);
      expect(UpiValidator.isValid('nimesh@ok1'), isFalse);
      expect(UpiValidator.isValid('nimesh@o'), isFalse);
    });

    test('rejects an address that is too short or starts with punctuation', () {
      expect(UpiValidator.isValid('a@ybl'), isFalse);
      expect(UpiValidator.isValid('.nimesh@ybl'), isFalse);
    });

    test('rejects null and empty', () {
      expect(UpiValidator.isValid(null), isFalse);
      expect(UpiValidator.isValid('  '), isFalse);
    });
  });

  test('UpiValidator.handle lowercases the provider', () {
    expect(UpiValidator.handle('Nimesh@OKHDFCBANK'), 'okhdfcbank');
    expect(UpiValidator.handle('broken'), isNull);
  });
}
