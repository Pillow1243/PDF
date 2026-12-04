import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/engine/pdf_engine.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';

enum _ReadingMode { day, night, sepia }

/// Viewer: continuous pages, pinch zoom, page indicator, go-to-page, outline,
/// in-document search, reading modes. Phase 0 renders pages from the fake
/// engine's text; the interaction model is final.
class ViewerScreen extends ConsumerStatefulWidget {
  const ViewerScreen({super.key, required this.documentId});

  final String documentId;

  @override
  ConsumerState<ViewerScreen> createState() => _ViewerScreenState();
}

class _ViewerScreenState extends ConsumerState<ViewerScreen> {
  int _page = 0;
  _ReadingMode _mode = _ReadingMode.day;
  String _query = '';
  bool _searching = false;
  final _searchController = TextEditingController();
  final _pageController = PageController();

  @override
  void dispose() {
    _searchController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  PdfDocument? _doc() {
    for (final d in ref.watch(libraryProvider)) {
      if (d.id == widget.documentId) return d;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final doc = _doc();
    if (doc == null) {
      return SheetScaffold(
        title: context.tr('viewerTitle'),
        leading: _BackButton(),
        body: EmptyState(
          icon: Ink.file,
          headline: context.tr('errorOpenFailed'),
          caption: context.tr('errorGeneric'),
        ),
      );
    }
    final settings = ref.watch(settingsProvider);
    final total = doc.pageCount;

    return Scaffold(
      backgroundColor: p.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              child: Row(
                children: [
                  _BackButton(),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(doc.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Tokens.body(17, locale, color: p.ink).copyWith(fontWeight: FontWeight.w600)),
                        Text(
                          context.trf('viewerPageOf', {
                            'page': Numerals.of(_page + 1, persian: settings.persianNumerals),
                            'total': Numerals.of(total, persian: settings.persianNumerals),
                          }),
                          style: Tokens.mono(11, color: p.faint),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _searching = !_searching),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: InkIcon(Ink.search, size: 22, color: p.muted),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showOutline(context, doc),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: InkIcon(Ink.list, size: 22, color: p.muted),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showModes(context),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: InkIcon(Ink.moon, size: 22, color: p.muted),
                    ),
                  ),
                ],
              ),
            ),
            if (_searching)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                child: FieldInput(
                  controller: _searchController,
                  hint: context.tr('viewerSearchHint'),
                  autofocus: true,
                  prefix: InkIcon(Ink.search, size: 18, color: p.faint),
                  onSubmitted: (v) => setState(() => _query = v),
                ),
              ),
            Expanded(
              child: _PageView(
                doc: doc,
                pageController: _pageController,
                mode: _mode,
                query: _query,
                onPage: (i) => setState(() => _page = i),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => _goTo(0),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: InkIcon(Ink.back, size: 20, color: p.muted),
                    ),
                  ),
                  Expanded(
                    child: StepScrubber(
                      value: _page,
                      max: (total - 1).clamp(0, 100000),
                      onChanged: _goTo,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _goTo(total - 1),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: InkIcon(Ink.chevronRight, size: 20, color: p.muted),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goTo(int page) {
    final doc = _doc();
    if (doc == null) return;
    final target = page.clamp(0, doc.pageCount - 1);
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
    );
    setState(() => _page = target);
  }

  void _showOutline(BuildContext context, PdfDocument doc) {
    final p = context.palette;
    final locale = context.locale;
    final engine = ref.read(engineProvider);
    engine.outline(doc).then((entries) {
      if (!mounted) return;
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
                  child: MonoLabel(context.tr('viewerOutline')),
                ),
                if (entries.isEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: Text(context.tr('viewerSearchNoResults'),
                        style: Tokens.body(15, locale, color: p.muted)),
                  )
                else
                  for (final e in entries)
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                        _goTo(e.page);
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                        child: Row(
                          children: [
                            Expanded(child: Text(e.title, style: Tokens.body(15, locale, color: p.ink))),
                            Text('${e.page + 1}', style: Tokens.mono(11, color: p.faint)),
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
    });
  }

  void _showModes(BuildContext context) {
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
                child: MonoLabel(context.tr('viewerMode')),
              ),
              for (final (mode, key) in [
                (_ReadingMode.day, 'viewerDay'),
                (_ReadingMode.night, 'viewerNight'),
                (_ReadingMode.sepia, 'viewerSepia'),
              ])
                GestureDetector(
                  onTap: () {
                    setState(() => _mode = mode);
                    Navigator.of(context).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    child: Row(
                      children: [
                        Expanded(child: Text(context.tr(key), style: Tokens.body(15, locale, color: p.ink))),
                        if (_mode == mode) InkIcon(Ink.check, size: 18, color: p.brand),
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

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/library'),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: InkIcon(Ink.back, size: 22, color: context.palette.muted),
      ),
    );
  }
}

class _PageView extends ConsumerWidget {
  const _PageView({
    required this.doc,
    required this.pageController,
    required this.mode,
    required this.query,
    required this.onPage,
  });

  final PdfDocument doc;
  final PageController pageController;
  final _ReadingMode mode;
  final String query;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engine = ref.watch(engineProvider);
    return PageView.builder(
      controller: pageController,
      itemCount: doc.pageCount,
      onPageChanged: onPage,
      itemBuilder: (context, i) => FutureBuilder<String>(
        future: engine.pageText(doc, i),
        builder: (context, snap) {
          final text = snap.data ?? '';
          final matches = query.isEmpty
              ? 0
              : text.toLowerCase().split(query.toLowerCase()).length - 1;
          return InteractiveViewer(
            minScale: 1,
            maxScale: 8,
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: _pageColor(),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: Tokens.paperShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      doc.title,
                      style: Tokens.display(20, context.locale, color: _inkColor()),
                    ),
                    const SizedBox(height: 4),
                    Text('${i + 1}', style: Tokens.mono(11, color: _inkColor().withValues(alpha: 0.6))),
                    const SizedBox(height: 16),
                    if (snap.connectionState == ConnectionState.waiting)
                      Text(context.tr('commonLoading'),
                          style: Tokens.body(15, context.locale, color: _inkColor()))
                    else if (query.isNotEmpty && matches == 0)
                      Text(context.tr('viewerSearchNoResults'),
                          style: Tokens.body(15, context.locale, color: _inkColor()))
                    else
                      Text(
                        text,
                        style: Tokens.body(15, context.locale, color: _inkColor()),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _pageColor() {
    switch (mode) {
      case _ReadingMode.day:
        return const Color(0xFFFDFBF6);
      case _ReadingMode.night:
        return const Color(0xFF1A1D21);
      case _ReadingMode.sepia:
        return const Color(0xFFF3E9D2);
    }
  }

  Color _inkColor() {
    switch (mode) {
      case _ReadingMode.day:
        return const Color(0xFF15171A);
      case _ReadingMode.night:
        return const Color(0xFFEDEAE3);
      case _ReadingMode.sepia:
        return const Color(0xFF3A2E1F);
    }
  }
}
