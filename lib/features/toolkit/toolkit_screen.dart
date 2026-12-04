import 'package:flutter/material.dart' hide Ink;

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';
import 'tool_index.dart';

/// Toolkit: a typographic index, not a wall of cards. Group headers in mono
/// small caps, hairline rows, one verb per row. Each row opens the tool's
/// real specification; the index is the build order and never claims a tool
/// is built before its phase.
class ToolkitScreen extends StatelessWidget {
  const ToolkitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);
    return SheetScaffold(
      title: context.tr('toolkitTitle'),
      subtitle: context.tr('toolkitSubtitle'),
      body: ListView(
        padding: EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(margin, 12, margin, 0),
            child: Text(context.tr('toolkitIndexNote'),
                style: Tokens.body(13, locale, color: p.muted)),
          ),
          for (final group in kToolGroups.keys) ...[
            SectionHeader(context.tr(kToolGroups[group]!.$1)),
            for (final tool in kToolIndex.where((t) => t.group == group))
              IndexRow(
                verb: tool.verb,
                description: tool.description,
                group: '${tool.number}',
                onTap: () => _showSpec(context, tool),
              ),
          ],
        ],
      ),
    );
  }

  void _showSpec(BuildContext context, ToolEntry tool) {
    final p = context.palette;
    final locale = context.locale;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SafeArea(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          decoration: BoxDecoration(
            color: p.raised,
            borderRadius: BorderRadius.circular(Tokens.radiusCard),
            border: Border.all(color: p.rule),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('${tool.number}', style: Tokens.mono(11, color: p.brand)),
                  const SizedBox(width: 10),
                  Text(tool.group, style: Tokens.mono(11, color: p.faint)),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: InkIcon(Ink.close, size: 20, color: p.muted),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(tool.verb, style: Tokens.display(26, locale, color: p.ink)),
              const SizedBox(height: 8),
              Text(tool.description, style: Tokens.body(15, locale, color: p.muted)),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MonoLabel(context.tr('toolSpecInputs')),
                        const SizedBox(height: 4),
                        Text(tool.inputs, style: Tokens.body(13, locale, color: p.ink)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MonoLabel(context.tr('toolSpecOutputs')),
                        const SizedBox(height: 4),
                        Text(tool.outputs, style: Tokens.body(13, locale, color: p.ink)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              InlineNotice(
                context.trf('toolArrives', {'phase': tool.phase}),
                kind: NoticeKind.info,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
