import 'package:bargon/core/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// i18n completeness: fails the build on any missing key. Never ship
/// half-loaded locales.
void main() {
  test('every supported locale has every key', () {
    final keys = AppLocalizations.allKeys;
    expect(keys, isNotEmpty);
    for (final locale in AppLocalizations.supported) {
      final strings = AppLocalizations.stringsFor(locale);
      for (final key in keys) {
        expect(strings.containsKey(key), isTrue,
            reason: 'missing key "$key" in ${locale.languageCode}');
        expect(strings[key]!.trim(), isNotEmpty,
            reason: 'empty value for "$key" in ${locale.languageCode}');
      }
    }
  });

  test('no locale has keys the source does not know', () {
    final keys = AppLocalizations.allKeys;
    for (final locale in AppLocalizations.supported) {
      final strings = AppLocalizations.stringsFor(locale);
      for (final key in strings.keys) {
        expect(keys.contains(key), isTrue,
            reason: 'unknown key "$key" in ${locale.languageCode}');
      }
    }
  });

  test('placeholders match between locales', () {
    final en = AppLocalizations.stringsFor(const Locale('en'));
    final fa = AppLocalizations.stringsFor(const Locale('fa'));
    final pattern = RegExp(r'\{[a-zA-Z]+\}');
    for (final key in AppLocalizations.allKeys) {
      final enPh = pattern.allMatches(en[key]!).map((m) => m.group(0)).toList()..sort();
      final faPh = pattern.allMatches(fa[key]!).map((m) => m.group(0)).toList()..sort();
      expect(faPh, enPh, reason: 'placeholder mismatch for "$key"');
    }
  });
}
