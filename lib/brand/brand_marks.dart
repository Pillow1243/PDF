import 'package:flutter/material.dart';

/// Brand marks as clean vector paths. Nothing raster ships.
///
/// Geometry is defined once, in a 100x100 box, and scaled by the painter.
/// The cube is a true isometric solid:
///   top vertex T(50,8)  right R(86,29)  centre B(50,50)
///   left L(14,29)       L2(14,71)       B2(50,92)  R2(86,71)
enum MarkVariant {
  /// Bargon full cut (>=48dp): fold, three rules, sparkle.
  bargonFull,

  /// Bargon small cut (<=32dp): two heavy rules, straight fold, no sparkle.
  bargonSmall,

  /// Byte Force company mark: F-cut on the left face, sparkle.
  byteForce,

  /// Single-fill silhouette for monochrome / themed icons.
  mono,
}

/// Draws a brand mark. [field] is the background the mark sits on (details are
/// cut out of the glyph in this colour); [glyph] is the glyph colour.
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    required this.variant,
    this.field = const Color(0xFFD21A3E),
    this.glyph = Colors.white,
  });

  final MarkVariant variant;
  final Color field;
  final Color glyph;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _MarkPainter(variant, field, glyph));
}

class _MarkPainter extends CustomPainter {
  _MarkPainter(this.variant, this.field, this.glyph);

  final MarkVariant variant;
  final Color field;
  final Color glyph;

  // Cube vertices in the 100x100 box.
  static const Offset t = Offset(50, 8);
  static const Offset r = Offset(86, 29);
  static const Offset b = Offset(50, 50);
  static const Offset l = Offset(14, 29);
  static const Offset l2 = Offset(14, 71);
  static const Offset b2 = Offset(50, 92);
  static const Offset r2 = Offset(86, 71);

  /// Rounded-corner polygon path.
  static Path roundedPoly(List<Offset> pts, double radius) {
    final path = Path();
    final n = pts.length;
    for (var i = 0; i < n; i++) {
      final prev = pts[(i - 1 + n) % n];
      final cur = pts[i];
      final next = pts[(i + 1) % n];
      final v1 = cur - prev;
      final v2 = next - cur;
      final d1 = v1.distance;
      final d2 = v2.distance;
      final p1 = cur - v1 * (radius / d1);
      final p2 = cur + v2 * (radius / d2);
      if (i == 0) {
        path.moveTo(p1.dx, p1.dy);
      } else {
        path.lineTo(p1.dx, p1.dy);
      }
      path.quadraticBezierTo(cur.dx, cur.dy, p2.dx, p2.dy);
    }
    path.close();
    return path;
  }

  /// Four-point sparkle, concave sides.
  static Path sparkle(Offset c, double radius) {
    final inner = radius * 0.26;
    final p = Path();
    final top = c + Offset(0, -radius);
    final right = c + Offset(radius, 0);
    final bottom = c + Offset(0, radius);
    final left = c + Offset(-radius, 0);
    final tr = c + Offset(inner, -inner);
    final br = c + Offset(inner, inner);
    final bl = c + Offset(-inner, inner);
    final tl = c + Offset(-inner, -inner);
    p.moveTo(top.dx, top.dy);
    p.quadraticBezierTo(tr.dx, tr.dy, right.dx, right.dy);
    p.quadraticBezierTo(br.dx, br.dy, bottom.dx, bottom.dy);
    p.quadraticBezierTo(bl.dx, bl.dy, left.dx, left.dy);
    p.quadraticBezierTo(tl.dx, tl.dy, top.dx, top.dy);
    p.close();
    return p;
  }

  /// A document rule on the left face: a parallelogram following the 30-degree
  /// face angle. [y] is the left-edge top y, [height] the rule thickness.
  static Path leftRule(double y, double height, {double x0 = 20, double x1 = 42}) {
    const slope = 21 / 36; // (50-29)/(50-14)
    final dx = x1 - x0;
    final dy = dx * slope;
    final p = Path();
    p.moveTo(x0, y);
    p.lineTo(x1, y + dy);
    p.lineTo(x1, y + dy + height);
    p.lineTo(x0, y + height);
    p.close();
    return p;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / 100;
    canvas.save();
    canvas.scale(s, s);

    final glyphPaint = Paint()..color = glyph;
    final fieldPaint = Paint()..color = field;

    // Silhouette.
    final silhouette = roundedPoly([t, r, r2, b2, l2, l], 5);
    canvas.drawPath(silhouette, glyphPaint);

    // Face divisions (field-coloured gaps).
    final divPaint = Paint()
      ..color = field
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(l + const Offset(1, 0), b, divPaint);
    canvas.drawLine(r + const Offset(-1, 0), b, divPaint);
    canvas.drawLine(b, b2, divPaint);

    switch (variant) {
      case MarkVariant.mono:
        break;
      case MarkVariant.bargonFull:
        // Three rules on the left face.
        for (var i = 0; i < 3; i++) {
          canvas.drawPath(leftRule(40 + i * 12, 5), fieldPaint);
        }
        // Folded corner: a curved edge near the right vertex; the white
        // triangle beyond it is the folded-back page.
        final fold = Path();
        fold.moveTo(66, 18.4);
        fold.quadraticBezierTo(80, 24, 78.4, 33.6);
        final foldPaint = Paint()
          ..color = field
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round;
        canvas.drawPath(fold, foldPaint);
        // Sparkle, top-left, outside the cube.
        canvas.drawPath(sparkle(const Offset(7, 21), 6.5), glyphPaint);
      case MarkVariant.bargonSmall:
        // Two heavy rules, no sparkle, straight fold.
        canvas.drawPath(leftRule(38, 8, x0: 19, x1: 43), fieldPaint);
        canvas.drawPath(leftRule(56, 8, x0: 19, x1: 43), fieldPaint);
        final foldPaint = Paint()
          ..color = field
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(const Offset(67, 19), const Offset(79, 33), foldPaint);
      case MarkVariant.byteForce:
        // F-cut on the left face.
        final f = Path();
        // Stem.
        f.moveTo(20, 36);
        f.lineTo(25, 36);
        f.lineTo(25, 68);
        f.lineTo(20, 68);
        f.close();
        // Top bar (30-degree parallelogram).
        f.moveTo(20, 36);
        f.lineTo(42, 48.8);
        f.lineTo(42, 53.8);
        f.lineTo(20, 41);
        f.close();
        // Middle bar.
        f.moveTo(20, 50);
        f.lineTo(38, 60.5);
        f.lineTo(38, 65.5);
        f.lineTo(20, 55);
        f.close();
        canvas.drawPath(f, fieldPaint);
        canvas.drawPath(sparkle(const Offset(7, 21), 6.5), glyphPaint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.variant != variant || old.field != field || old.glyph != glyph;
}

/// The Bargon wordmark: display serif, set as the app's name.
class Wordmark extends StatelessWidget {
  const Wordmark({super.key, this.size = 26, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final family = locale.languageCode == 'fa' ? 'Estedad' : 'Newsreader';
    return Text(
      'Bargon',
      style: TextStyle(
        fontFamily: family,
        fontSize: size,
        height: 1,
        letterSpacing: -0.02 * size,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
