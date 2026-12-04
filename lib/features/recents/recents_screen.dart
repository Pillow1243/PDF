import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';

/// Recents: documents with a resume position. Empty state until something
/// is opened.
class RecentsScreen extends ConsumerWidget {
  const RecentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final locale = context.locale;
    final resume = ref.watch(resumeProvider);
    final margin = Tokens.sideMargin(context);

    return SheetScaffold(
      title: context.tr('recentsTitle'),
      body: resume.isEmpty
          ? EmptyState(
              icon: Ink.recents,
              headline: context.tr('recentsEmptyHeadline'),
              caption: context.tr('recentsEmptyCaption'),
            )
          : ListView.builder(
              padding: EdgeInsets.only(bottom: 24),
              itemCount: resume.length,
              itemBuilder: (context, i) {
                final doc = resume[i];
                return GestureDetector(
                  onTap: () => context.go('/library/viewer/${doc.id}'),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(margin, 12, margin, 12),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 56,
                          decoration: BoxDecoration(
                            color: p.raised,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: p.rule),
                          ),
                          child: InkIcon(Ink.page, size: 20, color: p.faint),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(doc.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Tokens.body(15, locale, color: p.ink)
                                      .copyWith(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              Text(
                                context.trf('viewerPageOf', {
                                  'page': '${doc.lastPage + 1}',
                                  'total': '${doc.pageCount}',
                                }),
                                style: Tokens.mono(11, color: p.faint),
                              ),
                            ],
                          ),
                        ),
                        InkIcon(Ink.chevronRight, size: 18, color: p.faint),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
