// ────────────────────────────────────────────────────────────────
// Spacing, radius, icon size and stroke tokens
// The Figma variables on a 4-point scale, named after their step:
// `Spacing (4px) / 4 (16px)` → `AppSpacing.s4`. Half steps carry `Half`
// (`1,5 (6px)` → `AppSpacing.s1Half`). Widgets read sizes only from here or
// from a named constant in their own file.
// ────────────────────────────────────────────────────────────────

abstract final class AppSpacing {
  static const double sHalf = 2;
  static const double s1 = 4;
  static const double s1Half = 6;
  static const double s2 = 8;
  static const double s2Half = 10;
  static const double s3 = 12;
  static const double s3Half = 14;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;

  /// The side inset of a screen's content: (390 − 358) / 2.
  static const double screenH = s4;
}

abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 12;
  static const double mdPlus = 14;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;

  /// Fully rounded ends, whatever the height.
  static const double pill = 100;
}

abstract final class AppIconSize {
  static const double s16 = 16;
  static const double s18 = 18;
  static const double s20 = 20;
  static const double s24 = 24;
}

abstract final class AppStroke {
  static const double hairline = 0.5;
  static const double thin = 1;
}
