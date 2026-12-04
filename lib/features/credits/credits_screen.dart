import 'package:flutter/material.dart' hide Ink;
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';
import 'credits_data.dart';

/// Credits: complete, auto-generated, real. The list is generated from the
/// build (pubspec dependencies + bundled fonts) by tools/gen_credits.py and
/// committed as credits_data.dart. Nothing here is hand-typed.
class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);

    return SheetScaffold(
      title: context.tr('creditsTitle'),
      leading: GestureDetector(
        onTap: () => context.go('/settings'),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: InkIcon(Ink.back, size: 22, color: p.muted),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(margin, 12, margin, 0),
            child: Text(context.tr('creditsNote'),
                style: Tokens.body(13, locale, color: p.muted)),
          ),
          SectionHeader(context.tr('creditsFonts')),
          for (final font in CreditsData.fonts)
            _CreditRow(name: font.name, licence: font.licence, note: font.note),
          SectionHeader(context.tr('creditsPackages')),
          for (final pkg in CreditsData.packages)
            _CreditRow(name: pkg.name, licence: pkg.licence, note: pkg.note),
        ],
      ),
    );
  }
}

class _CreditRow extends StatelessWidget {
  const _CreditRow({required this.name, required this.licence, required this.note});

  final String name;
  final String licence;
  final String note;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(margin, 10, margin, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: Tokens.body(15, locale, color: p.ink)
                        .copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(note, style: Tokens.body(13, locale, color: p.muted)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(licence, style: Tokens.mono(11, color: p.faint)),
        ],
      ),
    );
  }
}
