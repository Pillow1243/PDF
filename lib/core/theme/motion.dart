import 'package:flutter/material.dart';

/// Motion law: 120-220 ms, easeOutCubic-ish, no springs, no bounce, no
/// overshoot. Paper slides and settles; nothing pulses or floats.
abstract final class Motion {
  static const Duration tick = Duration(milliseconds: 120);
  static const Duration settle = Duration(milliseconds: 180);
  static const Duration sheet = Duration(milliseconds: 220);
  static const Curve ease = Curves.easeOutCubic;

  static const int staggerMax = 6;
  static const Duration staggerStep = Duration(milliseconds: 20);

  static Duration stagger(int index) =>
      index >= staggerMax ? Duration.zero : staggerStep * index;

  /// Respect reduced motion: return zero when the OS asks for it.
  static Duration of(BuildContext context, Duration base) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : base;
}
