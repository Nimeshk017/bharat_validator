import 'package:indian_id_validators/indian_id_validators.dart';

void main() {
  // All identifiers below are synthetic.
  const samples = <String, String>{
    'PAN': 'ABCPD1234E',
    'GSTIN': '27AAPFU0939F1ZV',
    'IFSC': 'HDFC0001234',
    'UPI': 'nimesh@okhdfcbank',
    'Aadhaar': '2345 6789 0124',
    'Mobile': '+91 98765 43210',
  };

  print('--- valid input ---');
  samples.forEach((label, value) {
    print('$label  $value  ->  ${_check(label, value).isValid}');
  });

  print('\n--- invalid input, with reasons ---');
  const broken = <String, String>{
    'PAN': 'ABCZD1234E',
    'GSTIN': '27AAPFU0939F1ZX',
    'IFSC': 'HDFC1001234',
    'UPI': 'nimesh@ok1',
    'Aadhaar': '2345 6789 0214',
    'Mobile': '5876543210',
  };
  broken.forEach((label, value) {
    print('$label  $value  ->  ${_check(label, value).message}');
  });

  print('\n--- derived values ---');
  print('PAN entity type   ${PanValidator.entityType('ABCPD1234E')}');
  print('PAN masked        ${PanValidator.mask('ABCPD1234E')}');
  print('GSTIN state code  ${GstinValidator.stateCode('27AAPFU0939F1ZV')}');
  print('GSTIN holder PAN  ${GstinValidator.pan('27AAPFU0939F1ZV')}');
  print('IFSC bank         ${IfscValidator.bankCode('HDFC0001234')}');
  print('UPI handle        ${UpiValidator.handle('Nimesh@OKHDFCBANK')}');
  print('Aadhaar masked    ${AadhaarValidator.mask('234567890124')}');
  print('Mobile normalized ${MobileValidator.normalize('+91 98765 43210')}');
}

ValidationResult _check(String label, String value) => switch (label) {
      'PAN' => PanValidator.validate(value),
      'GSTIN' => GstinValidator.validate(value),
      'IFSC' => IfscValidator.validate(value),
      'UPI' => UpiValidator.validate(value),
      'Aadhaar' => AadhaarValidator.validate(value),
      _ => MobileValidator.validate(value),
    };
