import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/l10n/app_localizations.dart';
import 'core/providers.dart';
import 'core/router.dart';
import 'core/theme/tokens.dart';

/// Bargon root. Theme is re-tuned per mode (never inverted). No Material
/// component appears in the UI; MaterialApp is the shell only.
class BargonApp extends ConsumerWidget {
  const BargonApp({super.key});

  static ThemeData _theme(Brightness brightness, PaperPalette palette) {
    final base = brightness == Brightness.dark
        ? ThemeData.dark(useMaterial3: true)
        : ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: palette.bg,
      colorScheme: base.colorScheme.copyWith(
        primary: palette.brand,
        onPrimary: Colors.white,
        surface: palette.bg,
        onSurface: palette.ink,
      ),
      extensions: [palette],
      textTheme: base.textTheme.apply(
        bodyColor: palette.ink,
        displayColor: palette.ink,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);
    final dark = settings.theme == ThemeChoice.dark ||
        (settings.theme == ThemeChoice.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);
    final palette = dark ? PaperPalette.dark : PaperPalette.light;
    final textDirection =
        settings.locale.languageCode == 'fa' ? TextDirection.rtl : TextDirection.ltr;

    return MaterialApp.router(
      title: 'Bargon',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light, PaperPalette.light),
      darkTheme: _theme(Brightness.dark, PaperPalette.dark),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supported,
      localizationsDelegates: [
        _AppLocalizationsDelegate(),
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      textDirection: textDirection,
      routerConfig: router,
    );
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supported.any((l) => l.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale, AppLocalizations.stringsFor(locale));

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> oldDelegate) => false;
}
