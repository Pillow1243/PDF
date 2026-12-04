import 'package:bargon/core/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('latin numerals pass through', () {
    expect(Numerals.convert('123', persian: false), '123');
  });

  test('persian numerals convert digits', () {
    expect(Numerals.convert('123', persian: true), '۱۲۳');
    expect(Numerals.of(42, persian: true), '۴۲');
  });

  test('non-digits are untouched', () {
    expect(Numerals.convert('a1b', persian: true), 'a۱b');
  });
}
