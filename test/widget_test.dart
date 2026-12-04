import 'package:bargon/app.dart';
import 'package:bargon/core/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        settingsProvider.overrideWith((ref) {
          final n = SettingsNotifier();
          n.setLocale(const Locale('en'));
          n.setOnboarded();
          return n;
        }),
      ],
      child: const BargonApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('library renders', (tester) async {
    await _pump(tester);
    expect(find.text('Library'), findsWidgets);
  });
}
