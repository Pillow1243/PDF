import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';

/// Settings: language, theme, numerals, About, Credits, Channel.
/// The copyright line lives here and only here.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final locale = context.locale;
    final settings = ref.watch(settingsProvider);
    final margin = Tokens.sideMargin(context);

    return SheetScaffold(
      title: context.tr('settingsTitle'),
      body: ListView(
        padding: EdgeInsets.only(bottom: 24),
        children: [
          SectionHeader(context.tr('settingsLanguage')),
          _Row(
            label: context.tr('settingsLanguage'),
            value: settings.locale.languageCode == 'fa' ? 'فارسی' : 'English',
            onTap: () => _showLanguages(context, ref),
          ),
          SectionHeader(context.tr('settingsTheme')),
          _Row(
            label: context.tr('settingsTheme'),
            value: _themeLabel(context, settings.theme),
            onTap: () => _showThemes(context, ref),
          ),
          SectionHeader(context.tr('settingsNumerals')),
          _Row(
            label: context.tr('settingsNumerals'),
            value: settings.persianNumerals ? context.tr('numeralsPersian') : context.tr('numeralsLatin'),
            onTap: () => _showNumerals(context, ref),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(margin, 4, margin, 0),
            child: Text(context.tr('settingsNumeralsNote'),
                style: Tokens.body(13, locale, color: p.muted)),
          ),
          SectionHeader(context.tr('settingsAbout')),
          _Row(
            label: context.tr('settingsAbout'),
            onTap: () => context.go('/settings/about'),
          ),
          _Row(
            label: context.tr('settingsCredits'),
            onTap: () => context.go('/settings/credits'),
          ),
          _Row(
            label: context.tr('settingsChannel'),
            value: '@ByteForce_channel',
            icon: Ink.telegram,
            onTap: () => _openChannel(context),
          ),
          const SizedBox(height: 32),
          Center(
            child: Text(
              context.tr('settingsCopyright'),
              style: TextStyle(
                fontFamily: Tokens.fontMono,
                fontSize: 11,
                letterSpacing: 0.88,
                color: p.faint.withValues(alpha: 0.45),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _themeLabel(BuildContext context, ThemeChoice theme) {
    switch (theme) {
      case ThemeChoice.system:
        return context.tr('settingsThemeSystem');
      case ThemeChoice.light:
        return context.tr('settingsThemeLight');
      case ThemeChoice.dark:
        return context.tr('settingsThemeDark');
    }
  }

  void _showLanguages(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final locale = context.locale;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SafeArea(
        child: Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: p.raised,
            borderRadius: BorderRadius.circular(Tokens.radiusCard),
            border: Border.all(color: p.rule),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: MonoLabel(context.tr('settingsLanguage')),
              ),
              for (final (loc, label) in [
                (const Locale('en'), 'English'),
                (const Locale('fa'), 'فارسی'),
              ])
                GestureDetector(
                  onTap: () {
                    ref.read(settingsProvider.notifier).setLocale(loc);
                    Navigator.of(context).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(label,
                              style: Tokens.body(17, locale, color: p.ink)
                                  .copyWith(fontWeight: FontWeight.w600)),
                        ),
                        if (ref.watch(settingsProvider).locale == loc)
                          InkIcon(Ink.check, size: 18, color: p.brand),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _showThemes(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final locale = context.locale;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SafeArea(
        child: Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: p.raised,
            borderRadius: BorderRadius.circular(Tokens.radiusCard),
            border: Border.all(color: p.rule),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: MonoLabel(context.tr('settingsTheme')),
              ),
              for (final (value, key) in [
                (ThemeChoice.system, 'settingsThemeSystem'),
                (ThemeChoice.light, 'settingsThemeLight'),
                (ThemeChoice.dark, 'settingsThemeDark'),
              ])
                GestureDetector(
                  onTap: () {
                    ref.read(settingsProvider.notifier).setTheme(value);
                    Navigator.of(context).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Row(
                      children: [
                        Expanded(child: Text(context.tr(key), style: Tokens.body(15, locale, color: p.ink))),
                        if (ref.watch(settingsProvider).theme == value)
                          InkIcon(Ink.check, size: 18, color: p.brand),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _showNumerals(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final locale = context.locale;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SafeArea(
        child: Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: p.raised,
            borderRadius: BorderRadius.circular(Tokens.radiusCard),
            border: Border.all(color: p.rule),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: MonoLabel(context.tr('settingsNumerals')),
              ),
              for (final (value, key) in [
                (NumeralChoice.latin, 'numeralsLatin'),
                (NumeralChoice.persian, 'numeralsPersian'),
              ])
                GestureDetector(
                  onTap: () {
                    ref.read(settingsProvider.notifier).setNumerals(value);
                    Navigator.of(context).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Row(
                      children: [
                        Expanded(child: Text(context.tr(key), style: Tokens.body(15, locale, color: p.ink))),
                        if (ref.watch(settingsProvider).numerals == value)
                          InkIcon(Ink.check, size: 18, color: p.brand),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openChannel(BuildContext context) async {
    final uri = Uri.parse('https://t.me/ByteForce_channel');
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      final fallback = Uri.parse('tg://resolve?domain=ByteForce_channel');
      await launchUrl(fallback, mode: LaunchMode.externalApplication);
    }
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, this.value, this.icon, required this.onTap});

  final String label;
  final String? value;
  final InkIconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.fromLTRB(margin, 14, margin, 14),
        child: Row(
          children: [
            if (icon != null) ...[
              InkIcon(icon!, size: 20, color: p.muted),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(label, style: Tokens.body(15, locale, color: p.ink)),
            ),
            if (value != null)
              Text(value!, style: Tokens.mono(13, color: p.muted)),
            const SizedBox(width: 8),
            InkIcon(Ink.chevronRight, size: 18, color: p.faint),
          ],
        ),
      ),
    );
  }
}
