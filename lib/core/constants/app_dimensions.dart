/// Centralizes all spacing, sizing, radius and elevation values.
/// Always use these constants — never hardcode numbers directly in widgets.
abstract final class AppDimensions {
  // ── Spacing ────────────────────────────────────────────────────────────────
  static const double spaceXxs = 2.0;
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 24.0;
  static const double spaceXl = 32.0;
  static const double spaceXxl = 48.0;
  static const double spaceXxxl = 64.0;

  // ── Border radius ──────────────────────────────────────────────────────────
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusXxl = 32.0;
  static const double radiusFull = 999.0;

  // ── Icon sizes ─────────────────────────────────────────────────────────────
  static const double iconXs = 14.0;
  static const double iconSm = 18.0;
  static const double iconMd = 22.0;
  static const double iconLg = 28.0;
  static const double iconXl = 36.0;

  // ── Avatar sizes ───────────────────────────────────────────────────────────
  static const double avatarSm = 36.0;
  static const double avatarMd = 48.0;
  static const double avatarLg = 64.0;
  static const double avatarXl = 88.0;
  static const double avatarXxl = 100.0;

  // ── Component heights ──────────────────────────────────────────────────────
  static const double buttonHeight = 52.0;
  static const double buttonHeightSm = 40.0;
  static const double inputHeight = 52.0;
  static const double bottomNavHeight = 72.0;
  static const double appBarHeight = 56.0;
  static const double cardMinHeight = 72.0;
  static const double chipHeight = 32.0;

  // ── Screen padding ─────────────────────────────────────────────────────────
  static const double screenHorizontalPadding = 20.0;
  static const double screenVerticalPadding = 16.0;

  // ── Card ───────────────────────────────────────────────────────────────────
  static const double cardPadding = 16.0;
  static const double cardPaddingLg = 20.0;
  static const double cardElevation = 0.0;
  static const double cardBorderWidth = 0.5;

  // ── Border widths ──────────────────────────────────────────────────────────
  static const double borderThin = 0.5;
  static const double borderNormal = 1.0;
  static const double borderMedium = 1.5;
  static const double borderThick = 2.0;

  // ── Divider ────────────────────────────────────────────────────────────────
  static const double dividerThickness = 0.5;

  // ── Blur / shadow ──────────────────────────────────────────────────────────
  static const double blurSm = 8.0;
  static const double blurMd = 16.0;
  static const double blurLg = 24.0;
  static const double goldGlowBlur = 20.0;

  // ── Animation durations (ms) ───────────────────────────────────────────────
  static const int animFastMs = 200;
  static const int animNormalMs = 350;
  static const int animSlowMs = 500;
  static const int splashMs = 3000;
}
