import 'package:bargon/app.dart';
import 'package:bargon/core/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester, {Locale locale = const Locale('en')}) async {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        settingsProvider.overrideWith((ref) {
          final n = SettingsNotifier();
          n.setLocale(locale);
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
  testWidgets('library renders with documents', (tester) async {
    await _pump(tester);
    expect(find.text('Library'), findsWidgets);
    expect(find.text('Bargon sample'), findsWidgets);
  });

  testWidgets('bottom bar has four destinations', (tester) async {
    await _pump(tester);
    expect(find.text('library'), findsWidgets);
    expect(find.text('toolkit'), findsWidgets);
    expect(find.text('recents'), findsWidgets);
    expect(find.text('settings'), findsWidgets);
  });

  testWidgets('persian locale renders Persian text', (tester) async {
    await _pump(tester, locale: const Locale('fa'));
    expect(find.text('کتابخانه'), findsWidgets);
  });
}
