import 'package:flutter/material.dart' hide Ink;
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../brand/brand_marks.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';

/// About: where authorship is celebrated. Blue Byte Force mark in vector,
/// DESIGNED & ENGINEERED BY BYTE FORCE, app name, version, build date,
/// licence list, and the Telegram block.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _openChannel() async {
    final uri = Uri.parse('https://t.me/ByteForce_channel');
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      await launchUrl(Uri.parse('tg://resolve?domain=ByteForce_channel'),
          mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);

    return SheetScaffold(
      title: context.tr('aboutTitle'),
      leading: GestureDetector(
        onTap: () => context.go('/settings'),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: InkIcon(Ink.back, size: 22, color: p.muted),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(margin, 24, margin, 24),
        children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: p.cobalt,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(10),
              child: BrandMark(variant: MarkVariant.byteForce, field: p.cobalt),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(context.tr('aboutDesigned'),
                textAlign: TextAlign.center,
                style: Tokens.monoLabel(locale, color: p.cobalt)),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(context.tr('aboutAppName'),
                style: Tokens.display(34, locale, color: p.ink)),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(context.tr('tagline'),
                style: Tokens.body(15, locale, color: p.muted)),
          ),
          const SizedBox(height: 24),
          _InfoRow(label: context.tr('aboutVersion'), value: '1.0.0'),
          _InfoRow(label: context.tr('aboutBuildDate'), value: '2026-12-04'),
          _InfoRow(
            label: context.tr('aboutLicences'),
            onTap: () => context.go('/settings/credits'),
          ),
          _InfoRow(
            label: context.tr('aboutChannel'),
            value: '@ByteForce_channel',
            onTap: _openChannel,
          ),
          const SizedBox(height: 24),
          Center(
            child: GestureDetector(
              onTap: _openChannel,
              child: Text(context.tr('aboutFollow'),
                  style: Tokens.mono(11, color: p.cobalt)),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, this.value, this.onTap});

  final String label;
  final String? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Expanded(child: Text(label, style: Tokens.body(15, locale, color: p.ink))),
            if (value != null) Text(value!, style: Tokens.mono(13, color: p.muted)),
            if (onTap != null) ...[
              const SizedBox(width: 8),
              InkIcon(Ink.chevronRight, size: 18, color: p.faint),
            ],
          ],
        ),
      ),
    );
  }
}
