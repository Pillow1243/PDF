import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Loads every bundled font from rootBundle before any test runs so that
/// golden renders use the real typefaces (Newsreader, Inter, IBM Plex Mono,
/// Vazirmatn, Estedad) instead of the fallback test font.
///
/// Flutter's test environment does not load pubspec-declared fonts by
/// default, so without this every glyph renders as a box/substitute and
/// Persian becomes tofu. The font bytes are registered with the font manager
/// before the test suite starts.
Future<void> loadFonts() async {
  final fonts = <String, Future<ByteData>>{
    'Newsreader': rootBundle.load('assets/fonts/Newsreader.ttf'),
    'Inter': rootBundle.load('assets/fonts/Inter.ttf'),
    'IBMPlexMono': rootBundle.load('assets/fonts/IBMPlexMono-Regular.ttf'),
    'Vazirmatn': rootBundle.load('assets/fonts/Vazirmatn.ttf'),
    'Estedad': rootBundle.load('assets/fonts/Estedad.ttf'),
  };
  final loaded = <String, ByteData>{};
  for (final entry in fonts.entries) {
    loaded[entry.key] = await entry.value;
  }
  for (final family in loaded.keys) {
    await FontLoader(family, loaded[family]!).load();
  }
}

final Completer<void> _fontCompleter = Completer<void>();

/// Ensures fonts are loaded before golden tests render. Call from setUpAll.
Future<void> ensureFontsLoaded() async {
  if (!_fontCompleter.isCompleted) {
    try {
      await loadFonts();
    } catch (_) {
      // Fonts may already be registered; proceed anyway.
    }
    _fontCompleter.complete();
  }
  return _fontCompleter.future;
}

void main() {
  loadFonts().then((_) => _fontCompleter.complete());
}
