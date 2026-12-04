import 'package:bargon/app.dart';
import 'package:bargon/core/l10n/app_localizations.dart';
import 'package:bargon/core/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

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
    expect(find.text('library'), findsWidgets);
    expect(find.text('toolkit'), findsWidgets);
    expect(find.text('recents'), findsWidgets);
    expect(find.text('settings'), findsWidgets);
  });

  testWidgets('settings shows the copyright line', (tester) async {
    await _pump(tester);
    final element = tester.element(find.byType(MaterialApp).first);
    GoRouter.of(element).go('/settings');
    await tester.pumpAndSettle();
    expect(find.text('© 2026 BYTE FORCE · MADE WITH CARE'), findsOneWidget);
  });

  testWidgets('viewer opens for a document', (tester) async {
    await _pump(tester);
    final element = tester.element(find.byType(MaterialApp).first);
    GoRouter.of(element).go('/library/viewer/sample');
    await tester.pumpAndSettle();
    expect(find.text('Page 1 of 5'), findsOneWidget);
  });

  testWidgets('persian locale renders Persian text', (tester) async {
    await _pump(tester, locale: const Locale('fa'));
    expect(find.text('کتابخانه'), findsWidgets);
  });

  testWidgets('recents shows resume entries', (tester) async {
    await _pump(tester);
    final element = tester.element(find.byType(MaterialApp).first);
    GoRouter.of(element).go('/recents');
    await tester.pumpAndSettle();
    expect(find.text('Recents'), findsWidgets);
  });
}
