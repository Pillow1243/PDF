import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/engine/pdf_engine.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';

/// Library: real document cards with first-page thumbnails, list and grid
/// toggle, sort, search, favourites, and a continue-where-you-left-off strip.
/// Phase 0 runs against the fake engine; the UI is finished before native
/// code lands.
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.palette;
    final locale = context.locale;
    final docs = ref.watch(visibleDocumentsProvider);
    final resume = ref.watch(resumeProvider);
    final viewMode = ref.watch(libraryViewProvider);
    final sort = ref.watch(librarySortProvider);
    final query = ref.watch(libraryQueryProvider);
    final settings = ref.watch(settingsProvider);
    final margin = Tokens.sideMargin(context);

    return SheetScaffold(
      title: context.tr('libraryTitle'),
      subtitle: context.trf('libraryCount', {'count': Numerals.of(docs.length, persian: settings.persianNumerals)}),
      actions: [
        GestureDetector(
          onTap: () => ref.read(libraryViewProvider.notifier).toggle(),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: InkIcon(
              viewMode == LibraryViewMode.grid ? Ink.list : Ink.grid,
              size: 22,
              color: p.muted,
            ),
          ),
        ),
        GestureDetector(
          onTap: () => _showSort(context, ref),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: InkIcon(Ink.sort, size: 22, color: p.muted),
          ),
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(margin, 12, margin, 4),
            child: FieldInput(
              controller: TextEditingController(text: query),
              hint: context.tr('librarySearchHint'),
              prefix: InkIcon(Ink.search, size: 18, color: p.faint),
              onSubmitted: (v) => ref.read(libraryQueryProvider.notifier).set(v),
            ),
          ),
          Expanded(
            child: docs.isEmpty
                ? EmptyState(
                    icon: Ink.library,
                    headline: context.tr('libraryEmptyHeadline'),
                    caption: context.tr('libraryEmptyCaption'),
                  )
                : ListView(
                    padding: EdgeInsets.only(bottom: 24),
                    children: [
                      if (resume.isNotEmpty && query.isEmpty) ...[
                        SectionHeader(context.tr('continueReading')),
                        SizedBox(
                          height: 168,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(horizontal: margin),
                            itemCount: resume.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 12),
                            itemBuilder: (context, i) => SizedBox(
                              width: 120,
                              child: _DocCard(doc: resume[i]),
                            ),
                          ),
                        ),
                      ],
                      SectionHeader(context.tr('allDocuments')),
                      if (viewMode == LibraryViewMode.grid)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: margin),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.72,
                            ),
                            itemCount: docs.length,
                            itemBuilder: (context, i) => _DocCard(doc: docs[i]),
                          ),
                        )
                      else
                        for (final doc in docs) _DocRow(doc: doc),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  void _showSort(BuildContext context, WidgetRef ref) {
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
                child: MonoLabel(context.tr('librarySort')),
              ),
              for (final (value, key) in [
                (LibrarySort.name, 'sortName'),
                (LibrarySort.date, 'sortDate'),
                (LibrarySort.size, 'sortSize'),
              ])
                GestureDetector(
                  onTap: () {
                    ref.read(librarySortProvider.notifier).set(value);
                    Navigator.of(context).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Row(
                      children: [
                        Expanded(child: Text(context.tr(key), style: Tokens.body(15, locale, color: p.ink))),
                        if (ref.watch(librarySortProvider) == value)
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
}

class _DocCard extends StatelessWidget {
  const _DocCard({required this.doc});

  final PdfDocument doc;

  @override
  Widget build(BuildContext context) {
    return PaperThumb(
      title: doc.title,
      pageCount: doc.pageCount,
      onTap: () => context.go('/library/viewer/${doc.id}'),
    );
  }
}

class _DocRow extends StatelessWidget {
  const _DocRow({required this.doc});

  final PdfDocument doc;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);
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
                      style: Tokens.body(15, locale, color: p.ink).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(
                    '${Numerals.of(doc.pageCount, persian: false)} · ${_size(doc.sizeBytes)}',
                    style: Tokens.mono(11, color: p.faint),
                  ),
                ],
              ),
            ),
            if (doc.favourite) InkIcon(Ink.star, size: 18, color: p.brand),
          ],
        ),
      ),
    );
  }

  static String _size(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
