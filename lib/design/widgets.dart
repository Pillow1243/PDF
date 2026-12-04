import 'package:flutter/material.dart' hide Ink;

import '../core/theme/motion.dart';
import '../core/theme/tokens.dart';
import 'icons.dart';

export 'icons.dart';

/// A 1 px hairline rule.
class Rule extends StatelessWidget {
  const Rule({super.key, this.indent = 0, this.color});

  final double indent;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Container(height: Tokens.ruleWidth, color: color ?? p.rule),
    );
  }
}

/// All-caps mono section label.
class MonoLabel extends StatelessWidget {
  const MonoLabel(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Text(text.toUpperCase(), style: Tokens.monoLabel(context.locale, color: color ?? p.faint));
  }
}

/// A raised paper sheet: paper-raised fill, 10 dp radius, the one paper shadow.
class PaperSheet extends StatelessWidget {
  const PaperSheet({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final body = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: p.raised,
        borderRadius: BorderRadius.circular(Tokens.radiusCard),
        boxShadow: Tokens.paperShadow,
        border: Border.all(color: p.rule),
      ),
      child: child,
    );
    if (onTap == null) return body;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: body,
    );
  }
}

/// Primary / secondary / ghost button. 8 dp radius, 48 dp min target.
enum InkButtonKind { primary, secondary, ghost, destructive }

class InkButton extends StatelessWidget {
  const InkButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.kind = InkButtonKind.primary,
    this.icon,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final InkButtonKind kind;
  final InkIconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final enabled = onPressed != null;
    Color bg;
    Color fg;
    switch (kind) {
      case InkButtonKind.primary:
        bg = enabled ? p.brand : p.faint;
        fg = Colors.white;
        break;
      case InkButtonKind.destructive:
        bg = enabled ? p.brand : p.faint;
        fg = Colors.white;
        break;
      case InkButtonKind.secondary:
        bg = p.raised;
        fg = p.ink;
        break;
      case InkButtonKind.ghost:
        bg = Colors.transparent;
        fg = p.brand;
        break;
    }
    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          InkIcon(icon!, size: 18, color: fg),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Tokens.body(15, locale, color: fg).copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
    final button = GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: Motion.of(context, Motion.tick),
        curve: Motion.ease,
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(Tokens.radiusButton),
          border: kind == InkButtonKind.secondary ? Border.all(color: p.rule) : null,
        ),
        child: content,
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Screen scaffold: title (display serif), optional actions, body.
class SheetScaffold extends StatelessWidget {
  const SheetScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.leading,
    this.subtitle,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? leading;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(margin, 16, margin, 8),
            child: Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 8)],
                Expanded(
                  child: Column(
        mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Tokens.display(26, locale, color: p.ink)),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(subtitle!, style: Tokens.mono(11, color: p.faint)),
                      ],
                    ],
                  ),
                ),
                if (actions != null) ...actions!,
              ],
            ),
          ),
          const Rule(),
          Expanded(child: body),
        ],
      ),
    );
  }
}

/// Mono small-caps group header with a trailing rule.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final margin = Tokens.sideMargin(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(margin, 24, margin, 8),
      child: Row(
        children: [
          MonoLabel(label),
          const SizedBox(width: 12),
          const Expanded(child: Rule()),
        ],
      ),
    );
  }
}

/// One row of the toolkit index: mono group letter, verb, description.
class IndexRow extends StatelessWidget {
  const IndexRow({
    super.key,
    required this.verb,
    required this.description,
    this.group,
    this.onTap,
    this.trailing,
  });

  final String verb;
  final String description;
  final String? group;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final margin = Tokens.sideMargin(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.fromLTRB(margin, 12, margin, 12),
        child: Row(
          children: [
            if (group != null) ...[
              SizedBox(
                width: 28,
                child: Text(group!, style: Tokens.mono(11, color: p.brand)),
              ),
            ],
            Expanded(
              child: Column(
        mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(verb, style: Tokens.body(17, locale, color: p.ink).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(description, style: Tokens.body(13, locale, color: p.muted)),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

/// A document thumbnail: a paper card with a drawn first page.
class PaperThumb extends StatelessWidget {
  const PaperThumb({
    super.key,
    required this.title,
    required this.pageCount,
    this.thumbnail,
    this.selected = false,
    this.onTap,
  });

  final String title;
  final int pageCount;
  final Widget? thumbnail;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: p.raised,
          borderRadius: BorderRadius.circular(Tokens.radiusCard),
          border: Border.all(color: selected ? p.brand : p.rule, width: selected ? 2 : 1),
          boxShadow: Tokens.paperShadow,
        ),
        child: Column(
        mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: thumbnail ?? _PlaceholderPage(title: title),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: Column(
        mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: Tokens.body(13, locale, color: p.ink).copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text('$pageCount', style: Tokens.mono(11, color: p.faint)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
      color: p.bg,
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: Tokens.display(15, context.locale, color: p.ink)),
          const SizedBox(height: 8),
          for (var i = 0; i < 5; i++) ...[
            Container(height: 3, color: p.rule, margin: const EdgeInsets.only(bottom: 5)),
            if (i < 4) const SizedBox(height: 2),
          ],
        ],
      ),
    );
  }
}

/// Segmented control in mono.
class MonoSegmented<T> extends StatelessWidget {
  const MonoSegmented({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.raised,
        borderRadius: BorderRadius.circular(Tokens.radiusButton),
        border: Border.all(color: p.rule),
      ),
      padding: const EdgeInsets.all(2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (value, label) in options)
            GestureDetector(
              onTap: () => onChanged(value),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: Motion.of(context, Motion.tick),
                curve: Motion.ease,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: value == selected ? p.ink : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  label.toLowerCase(),
                  style: Tokens.mono(11, color: value == selected ? p.raised : p.muted),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Text input with a 4 dp radius and a hairline border.
class FieldInput extends StatelessWidget {
  const FieldInput({
    super.key,
    required this.controller,
    this.hint,
    this.onSubmitted,
    this.autofocus = false,
    this.prefix,
  });

  final TextEditingController controller;
  final String? hint;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final Widget? prefix;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    return Container(
      decoration: BoxDecoration(
        color: p.raised,
        borderRadius: BorderRadius.circular(Tokens.radiusInput),
        border: Border.all(color: p.rule),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          if (prefix != null) ...[prefix!, const SizedBox(width: 8)],
          Expanded(
            child: TextField(
              controller: controller,
              autofocus: autofocus,
              onSubmitted: onSubmitted,
              style: Tokens.body(15, locale, color: p.ink),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: Tokens.body(15, locale, color: p.faint),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A calm inline notice (info / warn / error). Never a toast that lies.
class InlineNotice extends StatelessWidget {
  const InlineNotice(this.message, {super.key, this.kind = NoticeKind.info, this.action});

  final String message;
  final NoticeKind kind;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    final Color fg;
    final InkIconData icon;
    switch (kind) {
      case NoticeKind.info:
        fg = p.cobalt;
        icon = Ink.info;
        break;
      case NoticeKind.warn:
        fg = p.warn;
        icon = Ink.alert;
        break;
      case NoticeKind.error:
        fg = p.brand;
        icon = Ink.alert;
        break;
      case NoticeKind.success:
        fg = p.ok;
        icon = Ink.checkCircle;
        break;
    }
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: p.raised,
        borderRadius: BorderRadius.circular(Tokens.radiusButton),
        border: Border.all(color: fg.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          InkIcon(icon, size: 18, color: fg),
          const SizedBox(width: 10),
          Expanded(child: Text(message, style: Tokens.body(13, locale, color: p.ink))),
          if (action != null) action!,
        ],
      ),
    );
  }
}

enum NoticeKind { info, warn, error, success }

/// Empty state: one monochrome line drawing, a serif line, one mono caption.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.headline,
    required this.caption,
  });

  final InkIconData icon;
  final String headline;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
        mainAxisSize: MainAxisSize.min,
          mainAxisSize: MainAxisSize.min,
          children: [
            InkIcon(icon, size: 48, color: p.faint),
            const SizedBox(height: 16),
            Text(headline, textAlign: TextAlign.center,
                style: Tokens.display(20, locale, color: p.ink)),
            const SizedBox(height: 8),
            Text(caption.toUpperCase(), textAlign: TextAlign.center,
                style: Tokens.monoLabel(locale, color: p.faint)),
          ],
        ),
      ),
    );
  }
}

/// Progress pill for background jobs.
class ProgressPill extends StatelessWidget {
  const ProgressPill({super.key, required this.label, required this.progress});

  final String label;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final locale = context.locale;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: p.raised,
        borderRadius: BorderRadius.circular(Tokens.radiusButton),
        border: Border.all(color: p.rule),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(strokeWidth: 2, color: p.brand),
          ),
          const SizedBox(width: 10),
          Text(label, style: Tokens.mono(11, color: p.muted)),
          const SizedBox(width: 10),
          Text('${(progress * 100).round()}%', style: Tokens.mono(11, color: p.ink)),
        ],
      ),
    );
  }
}

/// Custom bottom bar: thin line icons, 11 sp mono lowercase labels, short
/// active underline. Not Material's NavigationBar.
class BottomBar extends StatelessWidget {
  const BottomBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<(InkIconData, String)> destinations;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: p.raised,
        border: Border(top: BorderSide(color: p.rule)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (var i = 0; i < destinations.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => onTap(i),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 6),
                    child: Column(
        mainAxisSize: MainAxisSize.min,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkIcon(destinations[i].$1, size: 22,
                            color: i == selectedIndex ? p.ink : p.faint),
                        const SizedBox(height: 4),
                        Text(
                          destinations[i].$2.toLowerCase(),
                          style: Tokens.mono(11, color: i == selectedIndex ? p.ink : p.faint),
                        ),
                        const SizedBox(height: 4),
                        AnimatedContainer(
                          duration: Motion.of(context, Motion.tick),
                          curve: Motion.ease,
                          width: i == selectedIndex ? 20 : 0,
                          height: 2,
                          color: p.brand,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Fixed left rail for >=840 dp.
class Rail extends StatelessWidget {
  const Rail({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<(InkIconData, String)> destinations;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      width: 88,
      decoration: BoxDecoration(
        color: p.raised,
        border: Border(right: BorderSide(color: p.rule)),
      ),
      child: SafeArea(
        child: Column(
        mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < destinations.length; i++)
              GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Column(
        mainAxisSize: MainAxisSize.min,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkIcon(destinations[i].$1, size: 22,
                          color: i == selectedIndex ? p.ink : p.faint),
                      const SizedBox(height: 4),
                      Text(
                        destinations[i].$2.toLowerCase(),
                        style: Tokens.mono(11, color: i == selectedIndex ? p.ink : p.faint),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: Motion.of(context, Motion.tick),
                        curve: Motion.ease,
                        width: i == selectedIndex ? 20 : 0,
                        height: 2,
                        color: p.brand,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Step scrubber for long documents: a hairline with a draggable thumb.
class StepScrubber extends StatelessWidget {
  const StepScrubber({
    super.key,
    required this.value,
    required this.max,
    required this.onChanged,
  });

  final int value;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return SliderTheme(
      data: SliderThemeData(
        trackHeight: 2,
        activeTrackColor: p.brand,
        inactiveTrackColor: p.rule,
        thumbColor: p.ink,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
        overlayShape: SliderComponentShape.noOverlay,
      ),
      child: Slider(
        value: value.toDouble().clamp(0, max.toDouble()),
        max: max.toDouble(),
        divisions: max,
        onChanged: (v) => onChanged(v.round()),
      ),
    );
  }
}
