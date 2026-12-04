import 'dart:async';

import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Loads every bundled font from rootBundle so that golden renders use the
/// real typefaces (Newsreader, Inter, IBM Plex Mono, Vazirmatn, Estedad)
/// instead of the fallback test font.
///
/// Flutter's test environment does not load pubspec-declared fonts by
/// default, so without this every glyph renders as a box/substitute and
/// Persian becomes tofu. Call [ensureFontsLoaded] from setUpAll in any test
/// that renders text with the bundled fonts.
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
    final data = loaded[family]!;
    final font = ui.Font(data.buffer.asUint8List());
    final loader = FontLoader(family);
    loader.addFont(font);
    await loader.load();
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
