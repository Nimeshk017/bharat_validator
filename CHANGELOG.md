# Changelog

All notable changes to this package are documented here. This project follows
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## 0.1.1

- Re-release so pub.dev can verify the `repository` link. 0.1.0 was
  published before the repository held a matching `pubspec.yaml`.
  No code changes.

## 0.1.0

Initial release.

- `PanValidator` — format, entity type and masking.
- `GstinValidator` — format, state code, base-36 checksum, embedded PAN.
- `IfscValidator` — format, bank and branch code.
- `UpiValidator` — VPA format and provider handle.
- `AadhaarValidator` — format, leading-digit rule, Verhoeff checksum,
  formatting and masking.
- `MobileValidator` — format, normalisation and masking.
- `ValidationResult` with a `message` suitable for Flutter form validators.
