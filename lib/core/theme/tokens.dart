import 'package:flutter/material.dart';

/// Ink & Paper tokens. Single source of truth for colour, spacing, radii and
/// type. No other file in the app may hard-code a colour or a radius.
abstract final class Tokens {
  // ---- light (default) ----
  static const Color paper = Color(0xFFF6F2EA);
  static const Color paperRaised = Color(0xFFFDFBF6);
  static const Color ink = Color(0xFF15171A);
  static const Color inkMuted = Color(0xFF5E646C);
  static const Color inkFaint = Color(0xFF9AA0A6);
  static const Color rule = Color(0xFFDDD6C9);
  static const Color brand = Color(0xFFD21A3E);
  static const Color brandDeep = Color(0xFFA8122F);
  static const Color cobalt = Color(0xFF0048B7);
  static const Color ok = Color(0xFF2C6E49);
  static const Color warn = Color(0xFFB4761A);

  // ---- dark ("night ink", re-tuned, not inverted) ----
  static const Color nightBg = Color(0xFF121417);
  static const Color nightRaised = Color(0xFF1A1D21);
  static const Color nightInk = Color(0xFFEDEAE3);
  static const Color nightRule = Color(0xFF2A2E33);
  static const Color nightBrand = Color(0xFFF0436A);
  static const Color nightCobalt = Color(0xFF5B8FF0);

  // ---- geometry ----
  static const double grid = 8;
  static const double marginPhone = 20;
  static const double marginTablet = 24;
  static const double radiusCard = 10;
  static const double radiusButton = 8;
  static const double radiusInput = 4;
  static const double ruleWidth = 1;

  /// The one allowed shadow: a plausible paper shadow, nothing else.
  static const List<BoxShadow> paperShadow = [
    BoxShadow(color: Color(0x0F15171A), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0D15171A), blurRadius: 8, offset: Offset(0, 2)),
  ];

  // ---- type scale ----
  static const List<double> typeScale = [11, 13, 15, 17, 20, 26, 34, 44];

  static const String fontDisplay = 'Newsreader';
  static const String fontUi = 'Inter';
  static const String fontMono = 'IBMPlexMono';
  static const String fontUiFa = 'Vazirmatn';
  static const String fontDisplayFa = 'Estedad';

  static bool isFa(Locale locale) => locale.languageCode == 'fa';

  static String displayFamily(Locale locale) =>
      isFa(locale) ? fontDisplayFa : fontDisplay;

  static String uiFamily(Locale locale) => isFa(locale) ? fontUiFa : fontUi;

  static TextStyle display(double size, Locale locale, {Color? color}) =>
      TextStyle(
        fontFamily: displayFamily(locale),
        fontSize: size,
        height: 1.08,
        letterSpacing: -0.02 * size,
        color: color ?? ink,
      );

  static TextStyle body(double size, Locale locale, {Color? color}) =>
      TextStyle(
        fontFamily: uiFamily(locale),
        fontSize: size,
        height: 1.35,
        color: color ?? ink,
      );

  static TextStyle mono(double size, {Color? color}) => TextStyle(
        fontFamily: fontMono,
        fontSize: size,
        height: 1.3,
        color: color ?? inkMuted,
      );

  /// All-caps mono section label, +0.08 em tracking.
  static TextStyle monoLabel(Locale locale, {Color? color}) => TextStyle(
        fontFamily: fontMono,
        fontSize: 11,
        height: 1.2,
        letterSpacing: 0.88,
        color: color ?? inkFaint,
      );

  static double sideMargin(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600 ? marginTablet : marginPhone;
}

/// Theme extension carrying the active palette through the tree.
class PaperPalette extends ThemeExtension<PaperPalette> {
  const PaperPalette({
    required this.bg,
    required this.raised,
    required this.ink,
    required this.muted,
    required this.faint,
    required this.rule,
    required this.brand,
    required this.brandDeep,
    required this.cobalt,
    required this.ok,
    required this.warn,
  });

  final Color bg;
  final Color raised;
  final Color ink;
  final Color muted;
  final Color faint;
  final Color rule;
  final Color brand;
  final Color brandDeep;
  final Color cobalt;
  final Color ok;
  final Color warn;

  static const PaperPalette light = PaperPalette(
    bg: Tokens.paper,
    raised: Tokens.paperRaised,
    ink: Tokens.ink,
    muted: Tokens.inkMuted,
    faint: Tokens.inkFaint,
    rule: Tokens.rule,
    brand: Tokens.brand,
    brandDeep: Tokens.brandDeep,
    cobalt: Tokens.cobalt,
    ok: Tokens.ok,
    warn: Tokens.warn,
  );

  static const PaperPalette dark = PaperPalette(
    bg: Tokens.nightBg,
    raised: Tokens.nightRaised,
    ink: Tokens.nightInk,
    muted: Color(0xFFA7ADB5),
    faint: Color(0xFF7C828A),
    rule: Tokens.nightRule,
    brand: Tokens.nightBrand,
    brandDeep: Color(0xFFD6335C),
    cobalt: Tokens.nightCobalt,
    ok: Color(0xFF5FB98A),
    warn: Color(0xFFD9A45B),
  );

  @override
  PaperPalette copyWith({
    Color? bg,
    Color? raised,
    Color? ink,
    Color? muted,
    Color? faint,
    Color? rule,
    Color? brand,
    Color? brandDeep,
    Color? cobalt,
    Color? ok,
    Color? warn,
  }) =>
      PaperPalette(
        bg: bg ?? this.bg,
        raised: raised ?? this.raised,
        ink: ink ?? this.ink,
        muted: muted ?? this.muted,
        faint: faint ?? this.faint,
        rule: rule ?? this.rule,
        brand: brand ?? this.brand,
        brandDeep: brandDeep ?? this.brandDeep,
        cobalt: cobalt ?? this.cobalt,
        ok: ok ?? this.ok,
        warn: warn ?? this.warn,
      );

  @override
  PaperPalette lerp(PaperPalette? other, double t) {
    if (other == null) return this;
    return PaperPalette(
      bg: Color.lerp(bg, other.bg, t)!,
      raised: Color.lerp(raised, other.raised, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      faint: Color.lerp(faint, other.faint, t)!,
      rule: Color.lerp(rule, other.rule, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      brandDeep: Color.lerp(brandDeep, other.brandDeep, t)!,
      cobalt: Color.lerp(cobalt, other.cobalt, t)!,
      ok: Color.lerp(ok, other.ok, t)!,
      warn: Color.lerp(warn, other.warn, t)!,
    );
  }
}

extension PaperContext on BuildContext {
  PaperPalette get palette => Theme.of(this).extension<PaperPalette>()!;
  Locale get locale => Localizations.localeOf(this);
}
