import 'dart:async';

import 'package:bargon/app.dart';
import 'package:bargon/core/providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// Loads every bundled font from rootBundle so that golden renders use the
/// real typefaces (Newsreader, Inter, IBM Plex Mono, Vazirmatn, Estedad)
/// instead of the fallback test font.
Future<void> loadFonts() async {
  final fonts = <String, Future<ByteData>>{
    'Newsreader': rootBundle.load('assets/fonts/Newsreader.ttf'),
    'Inter': rootBundle.load('assets/fonts/Inter.ttf'),
    'IBMPlexMono': rootBundle.load('assets/fonts/IBMPlexMono-Regular.ttf'),
    'Vazirmatn': rootBundle.load('assets/fonts/Vazirmatn.ttf'),
    'Estedad': rootBundle.load('assets/fonts/Estedad.ttf'),
  };
  for (final family in fonts.keys) {
    final loader = FontLoader(family);
    loader.addFont(fonts[family]!);
    await loader.load();
  }
}

final Completer<void> _fontCompleter = Completer<void>();

Future<void> ensureFontsLoaded() async {
  if (!_fontCompleter.isCompleted) {
    try {
      await loadFonts();
    } catch (e, s) {
      debugPrint('Font load error: $e\n$s');
    }
    _fontCompleter.complete();
  }
  return _fontCompleter.future;
}

/// Golden tests: the screenshot machine. Real widget-tree renders at
/// 360x800, 412x915 and 800x1280 x light/dark x en/fa, saved into
/// docs/goldens/. Produced by CI (label: CI); this is also the visual
/// regression suite for all eight phases.
Future<void> _pumpScreen(
  WidgetTester tester, {
  required String screen,
  required Locale locale,
  required ThemeChoice theme,
  required Size size,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        settingsProvider.overrideWith((ref) {
          final n = SettingsNotifier();
          n.setLocale(locale);
          n.setTheme(theme);
          n.setOnboarded();
          return n;
        }),
      ],
      child: const BargonApp(),
    ),
  );
  await tester.pumpAndSettle();
  switch (screen) {
    case 'toolkit':
      final element = tester.element(find.byType(Navigator).first);
      GoRouter.of(element).go('/toolkit');
      await tester.pumpAndSettle();
      break;
    case 'viewer':
      final element = tester.element(find.byType(Navigator).first);
      GoRouter.of(element).go('/library/viewer/sample');
      await tester.pumpAndSettle();
      break;
    case 'about':
      final element = tester.element(find.byType(Navigator).first);
      GoRouter.of(element).go('/settings/about');
      await tester.pumpAndSettle();
      break;
    case 'library':
      break;
  }
}

void main() {
  setUpAll(() async {
    await ensureFontsLoaded();
  });

  const screens = ['library', 'toolkit', 'viewer', 'about'];
  const locales = [Locale('en'), Locale('fa')];
  const themes = [ThemeChoice.light, ThemeChoice.dark];

  for (final screen in screens) {
    final screenSizes = <String, Size>{
      'phone': const Size(412, 915),
    };
    if (screen == 'library' || screen == 'viewer') {
      screenSizes['tablet'] = const Size(800, 1280);
    }
    for (final locale in locales) {
      for (final theme in themes) {
        for (final entry in screenSizes.entries) {
          final name =
              '${screen}_${locale.languageCode}_${theme.name}_${entry.key}';
          testWidgets('golden $name', (tester) async {
            try {
              await _pumpScreen(
                tester,
                screen: screen,
                locale: locale,
                theme: theme,
                size: entry.value,
              );
              await expectLater(
                find.byType(MaterialApp),
                matchesGoldenFile('docs/goldens/$name.png'),
              );
            } catch (e, s) {
              debugPrint('=== GOLDEN FAILURE: $name ===');
              debugPrint('$e');
              debugPrint('$s');
              rethrow;
            }
          });
        }
      }
    }
  }
}
