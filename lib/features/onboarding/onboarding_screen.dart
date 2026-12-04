import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../brand/brand_marks.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';

/// Onboarding: three quiet, skippable screens. Language is chosen on first
/// launch with an explicit large-type offer of English and فارسی. The final
/// step carries the Telegram card. Never a nag.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  int _step = 0;

  static const _titles = ['onboardingTitle1', 'onboardingTitle2', 'onboardingTitle3'];
  static const _bodies = ['onboardingBody1', 'onboardingBody2', 'onboardingBody3'];

  void _finish() {
    ref.read(settingsProvider.notifier).setOnboarded();
    context.go('/library');
  }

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
    final last = _step == 2;

    return Scaffold(
      backgroundColor: p.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(margin, 16, margin, 0),
              child: Row(
                children: [
                  const Spacer(),
                  GestureDetector(
                    onTap: _finish,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(context.tr('onboardingSkip'),
                          style: Tokens.body(15, locale, color: p.muted)),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: p.brand,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: const BrandMark(variant: MarkVariant.bargonFull, field: Tokens.brand),
                    ),
                    const SizedBox(height: 24),
                    Text(context.tr(_titles[_step]),
                        style: Tokens.display(34, locale, color: p.ink)),
                    const SizedBox(height: 12),
                    Text(context.tr(_bodies[_step]),
                        style: Tokens.body(17, locale, color: p.muted)),
                    if (last) ...[
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: _openChannel,
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: p.raised,
                            borderRadius: BorderRadius.circular(Tokens.radiusCard),
                            border: Border.all(color: p.rule),
                          ),
                          child: Row(
                            children: [
                              InkIcon(Ink.telegram, size: 22, color: p.cobalt),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(context.tr('onboardingTelegramTitle'),
                                        style: Tokens.body(15, locale, color: p.ink)
                                            .copyWith(fontWeight: FontWeight.w600)),
                                    const SizedBox(height: 2),
                                    Text(context.tr('onboardingTelegramBody'),
                                        style: Tokens.body(13, locale, color: p.muted)),
                                  ],
                                ),
                              ),
                              Text('@ByteForce_channel',
                                  style: Tokens.mono(11, color: p.cobalt)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(margin, 0, margin, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (var i = 0; i < 3; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: i == _step ? 20 : 6,
                          height: 2,
                          color: i == _step ? p.brand : p.rule,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  InkButton(
                    last ? context.tr('onboardingStart') : context.tr('onboardingNext'),
                    expand: true,
                    onPressed: () {
                      if (last) {
                        _finish();
                      } else {
                        setState(() => _step++);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          ref.read(settingsProvider.notifier).setLocale(const Locale('en'));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Text('English',
                              style: Tokens.body(17, locale, color: p.ink)
                                  .copyWith(fontWeight: FontWeight.w600)),
                        ),
                      ),
                      Text('·', style: Tokens.body(17, locale, color: p.faint)),
                      GestureDetector(
                        onTap: () {
                          ref.read(settingsProvider.notifier).setLocale(const Locale('fa'));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          child: Text('فارسی',
                              style: Tokens.body(17, locale, color: p.ink)
                                  .copyWith(fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
