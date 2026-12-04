import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/providers.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';
import '../toolkit/tool_index.dart';

/// Command palette: fuzzy search across tools, files, folders and settings.
/// Keyboard navigable. The power-user signature.
class _Entry {
  const _Entry(this.title, this.subtitle, this.group, this.onTap);
  final String title;
  final String subtitle;
  final String group;
  final VoidCallback onTap;
}

Future<void> showCommandPalette(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const CommandPalette(),
  );
}

class CommandPalette extends ConsumerStatefulWidget {
  const CommandPalette({super.key});

  @override
  ConsumerState<CommandPalette> createState() => _CommandPaletteState();
}

class _CommandPaletteState extends ConsumerState<CommandPalette> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  int _selected = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() => _selected = 0));
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  List<_Entry> _entries(BuildContext context) {
    final query = _controller.text.trim().toLowerCase();
    final docs = ref.watch(libraryProvider);
    final entries = <_Entry>[
      for (final tool in kToolIndex)
        _Entry(tool.verb, tool.description, context.tr('commandTools'), () {
          Navigator.of(context).pop();
          context.go('/toolkit');
        }),
      for (final doc in docs)
        _Entry(doc.title, '${doc.pageCount} ${context.tr('commonPages').replaceAll('{count}', '')}'.trim(),
            context.tr('commandFiles'), () {
          Navigator.of(context).pop();
          context.go('/library/viewer/${doc.id}');
        }),
      _Entry(context.tr('settingsLanguage'), context.tr('settingsTitle'), context.tr('commandSettings'), () {
        Navigator.of(context).pop();
        context.go('/settings');
      }),
      _Entry(context.tr('settingsTheme'), context.tr('settingsTitle'), context.tr('commandSettings'), () {
        Navigator.of(context).pop();
        context.go('/settings');
      }),
      _Entry(context.tr('settingsAbout'), context.tr('settingsTitle'), context.tr('commandSettings'), () {
        Navigator.of(context).pop();
        context.go('/settings/about');
      }),
    ];
    if (query.isEmpty) return entries.take(12).toList();
    return entries.where((e) => e.title.toLowerCase().contains(query)).take(12).toList();
  }

  void _run(List<_Entry> entries) {
    if (entries.isEmpty) return;
    final entry = entries[_selected.clamp(0, entries.length - 1)];
    entry.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final entries = _entries(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: Container(
          decoration: BoxDecoration(
            color: p.raised,
            borderRadius: BorderRadius.circular(Tokens.radiusCard),
            boxShadow: Tokens.paperShadow,
            border: Border.all(color: p.rule),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    InkIcon(Ink.search, size: 20, color: p.faint),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        focusNode: _focus,
                        style: Tokens.body(17, locale, color: p.ink),
                        decoration: InputDecoration(
                          hintText: context.tr('commandHint'),
                          hintStyle: Tokens.body(15, locale, color: p.faint),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _run(entries),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: InkIcon(Ink.close, size: 20, color: p.muted),
                    ),
                  ],
                ),
              ),
              const Rule(),
              Flexible(
                child: entries.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(context.tr('commandNoResults'),
                            style: Tokens.body(15, locale, color: p.muted)),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: entries.length,
                        itemBuilder: (context, i) {
                          final e = entries[i];
                          final selected = i == _selected;
                          return GestureDetector(
                            onTap: () {
                              setState(() => _selected = i);
                              _run(entries);
                            },
                            onHover: (_) => setState(() => _selected = i),
                            child: Container(
                              color: selected ? p.bg : Colors.transparent,
                              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(e.title,
                                            style: Tokens.body(15, locale, color: p.ink)
                                                .copyWith(fontWeight: FontWeight.w600)),
                                        const SizedBox(height: 2),
                                        Text(e.subtitle,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Tokens.body(13, locale, color: p.muted)),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(e.group.toUpperCase(),
                                      style: Tokens.mono(11, color: p.faint)),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
