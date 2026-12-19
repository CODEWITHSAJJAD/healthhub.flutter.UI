import 'package:flutter_test/flutter_test.dart';
import 'package:healthhub_flutter_ui/core/utils/input_formatters.dart';
import 'package:healthhub_flutter_ui/core/utils/validators.dart';

void main() {
  group('Validators contact helpers', () {
    test('recognizes valid email addresses', () {
      expect(Validators.isEmail('patient@demo.com'), isTrue);
      expect(Validators.isEmail('not-an-email'), isFalse);
    });

    test('normalizes Pakistani phone numbers', () {
      expect(Validators.normalizePhone('0300 1234567'), '+923001234567');
      expect(Validators.normalizePhone('923001234567'), '+923001234567');
      expect(Validators.normalizePhone('00923001234567'), '+923001234567');
      expect(Validators.normalizePhone('12345'), isNull);
    });

    test('normalizes identifiers by type', () {
      expect(
        Validators.normalizeIdentifier(' Patient@Demo.com '),
        'patient@demo.com',
      );
      expect(Validators.normalizeIdentifier('03001234567'), '+923001234567');
      expect(Validators.normalizeIdentifier('invalid'), isNull);
    });

    test('formats CNIC digits', () {
      expect(Validators.normalizeCnic('3520212345671'), '35202-1234567-1');
    });

    test('formats CNIC input progressively', () {
      const formatter = CnicInputFormatter();
      const oldValue = TextEditingValue.empty;
      final result = formatter.formatEditUpdate(
        oldValue,
        const TextEditingValue(text: '3520212345671'),
      );
      expect(result.text, '35202-1234567-1');
      expect(result.selection.baseOffset, result.text.length);
    });
  });
}
