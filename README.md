# indian_id_validators

[![pub package](https://img.shields.io/pub/v/indian_id_validators.svg)](https://pub.dev/packages/indian_id_validators)

Validators for Indian identifiers — **PAN**, **GSTIN**, **IFSC**, **UPI**,
**Aadhaar** and **mobile numbers**. Pure Dart, zero dependencies, works in
Flutter, server-side Dart and the web.

Most Indian apps hand-roll these regexes and skip the checksums. This package
does the format *and* the arithmetic: GSTIN's base-36 check character and
Aadhaar's Verhoeff digit both catch typos a regex never will.

## Features

| Validator | Checks |
|---|---|
| `PanValidator` | 10-character layout, entity type, masking |
| `GstinValidator` | 15-character layout, state code, **base-36 checksum**, embedded PAN |
| `IfscValidator` | 11-character layout, bank and branch code split |
| `UpiValidator` | VPA form, provider handle |
| `AadhaarValidator` | 12 digits, leading-digit rule, **Verhoeff checksum**, formatting and masking |
| `MobileValidator` | 10 digits with `+91`/`0` prefixes, normalisation, masking |

## Install

```sh
dart pub add indian_id_validators
```

## Usage

Every validator has the same two entry points:

```dart
import 'package:indian_id_validators/indian_id_validators.dart';

void main() {
  // Quick boolean check.
  PanValidator.isValid('ABCPD1234E');        // true
  GstinValidator.isValid('27AAPFU0939F1ZV'); // true
  IfscValidator.isValid('HDFC0001234');      // true
  UpiValidator.isValid('nimesh@okhdfcbank'); // true
  MobileValidator.isValid('+91 98765 43210');// true

  // Why it failed.
  final result = GstinValidator.validate('27AAPFU0939F1ZX');
  print(result.isValid); // false
  print(result.message); // GSTIN failed its checksum — check for a typo
}
```

Input is forgiving: surrounding whitespace, lowercase, and the spaces or
dashes people type into Aadhaar and phone fields are all handled.

### In a Flutter form

`validate` returns a `ValidationResult` whose `message` is `null` when valid —
exactly the shape `FormField.validator` wants:

```dart
TextFormField(
  decoration: const InputDecoration(labelText: 'PAN'),
  textCapitalization: TextCapitalization.characters,
  validator: (value) => PanValidator.validate(value).message,
)
```

### Extras

```dart
PanValidator.entityType('ABCPD1234E');     // PanEntityType.individual
PanValidator.mask('ABCPD1234E');           // ******234E

GstinValidator.stateCode('27AAPFU0939F1ZV'); // 27
GstinValidator.pan('27AAPFU0939F1ZV');       // AAPFU0939F
GstinValidator.checkDigit('27AAPFU0939F1Z'); // V

IfscValidator.bankCode('HDFC0001234');     // HDFC
IfscValidator.branchCode('HDFC0001234');   // 001234

UpiValidator.handle('Nimesh@OKHDFCBANK');  // okhdfcbank

AadhaarValidator.format('234567890124');   // 2345 6789 0124
AadhaarValidator.mask('234567890124');     // XXXX XXXX 0124

MobileValidator.normalize('+91 98765 43210'); // 9876543210
MobileValidator.mask('+919876543210');        // 98****3210
```

## What this package does not do

These are **offline format and checksum checks**. A value that passes is
well-formed; it is not confirmed to exist.

- A valid Aadhaar checksum does not mean UIDAI issued that number.
- A valid GSTIN does not mean the registration is active — query the GST
  portal for that.
- A valid IFSC does not mean the branch exists — check the RBI directory.
- A valid UPI VPA does not mean the account can receive money — only a
  PSP's VPA-verification API can tell you that.

Use these to catch typos before a network call, not as a substitute for one.

All identifiers in this README, the tests and the example are synthetic.

## Contributing

Issues and pull requests are welcome. Run `dart analyze` and `dart test`
before opening one.

## License

MIT — see [LICENSE](LICENSE).
