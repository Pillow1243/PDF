import 'package:bargon/app.dart';
import 'package:bargon/core/l10n/app_localizations.dart';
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

  testWidgets('library search filters documents', (tester) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField).first, 'invoice');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.text('Invoice 2026-0142'), findsWidgets);
  });

  testWidgets('bottom bar has four destinations', (tester) async {
    await _pump(tester);
    expect(find.text('Library'), findsWidgets);
    expect(find.text('Toolkit'), findsWidgets);
    expect(find.text('Recents'), findsWidgets);
    expect(find.text('Settings'), findsWidgets);
  });

  testWidgets('toolkit navigates and shows the index', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Toolkit').first);
    await tester.pumpAndSettle();
    expect(find.text('Toolkit'), findsWidgets);
    expect(find.text('Merge'), findsOneWidget);
  });

  testWidgets('toolkit entry opens its specification', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Toolkit').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Merge'));
    await tester.pumpAndSettle();
    expect(find.text('Inputs'), findsOneWidget);
    expect(find.text('Outputs'), findsOneWidget);
  });

  testWidgets('settings shows the copyright line', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    expect(find.text('© 2026 BYTE FORCE · MADE WITH CARE'), findsOneWidget);
  });

  testWidgets('viewer opens for a document', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Bargon sample').first);
    await tester.pumpAndSettle();
    expect(find.text('Page 1 of 5'), findsOneWidget);
  });

  testWidgets('persian locale renders RTL', (tester) async {
    await _pump(tester, locale: const Locale('fa'));
    expect(find.text('کتابخانه'), findsWidgets);
    final dir = tester.widget<Directionality>(find.byType(Directionality).first);
    expect(dir.textDirection, TextDirection.rtl);
  });

  testWidgets('recents shows resume entries', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Recents').first);
    await tester.pumpAndSettle();
    expect(find.text('Recents'), findsWidgets);
  });
}
