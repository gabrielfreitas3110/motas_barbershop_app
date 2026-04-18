import 'package:flutter/material.dart';

/// Central design-system color tokens.
/// Every color value in the app must come from here — never hardcode hex.
abstract final class AppColors {
  // ── Backgrounds (warm-dark) ────────────────────────────────────────────────
  /// True near-black, slight warm undertone — the richest background.
  static const Color scaffold = Color(0xFF0B0A08);

  /// Elevated surface — used for cards, inputs, sheets.
  static const Color surface = Color(0xFF131210);

  /// Further elevated — used inside cards, chips.
  static const Color surfaceElevated = Color(0xFF1C1A17);

  /// Highest elevation — selected states, hover.
  static const Color surfaceHighest = Color(0xFF252320);

  /// Subtle tint for overlay backgrounds.
  static const Color surfaceOverlay = Color(0xFF2E2C28);

  // ── Primary – Champagne Gold ───────────────────────────────────────────────
  /// Main brand color: warm champagne-gold. Not too yellow, not too orange.
  static const Color primary = Color(0xFFC8A84B);

  /// Lighter variant – hover states, subtle tint backgrounds.
  static const Color primaryLight = Color(0xFFDDBE6E);

  /// Deeper variant – pressed state, shadow tints.
  static const Color primaryDark = Color(0xFF9A7A28);

  /// Muted gold – section labels, decorative lines.
  static const Color primaryMuted = Color(0xFF7A6018);

  /// Surface with a very subtle gold tint – premium card backgrounds.
  static const Color surfaceGold = Color(0xFF1A1608);

  /// Text color on a gold background.
  static const Color onPrimary = Color(0xFF0B0A08);

  // ── Text ───────────────────────────────────────────────────────────────────
  /// Warm off-white – primary reading text, titles.
  static const Color textPrimary = Color(0xFFF4EFE6);

  /// Warm mid-gray – secondary text, subtitles, labels.
  static const Color textSecondary = Color(0xFF9D9386);

  /// Warm dark-gray – disabled, hints, placeholders.
  static const Color textDisabled = Color(0xFF5A5248);

  /// Inversed text – for use on light backgrounds (rare).
  static const Color textInverse = Color(0xFF0B0A08);

  // ── Borders & Dividers ─────────────────────────────────────────────────────
  /// Default subtle border – cards, inputs in rest state.
  static const Color border = Color(0xFF2A2720);

  /// Faint divider – list separators.
  static const Color divider = Color(0xFF1E1C18);

  /// Gold-tinted border for active/featured cards.
  static const Color borderGold = Color(0xFF5A4820);

  // ── Semantic / Status ──────────────────────────────────────────────────────
  /// Forest green – confirmed, completed, positive.
  static const Color success = Color(0xFF3DAB6A);
  static const Color successMuted = Color(0xFF1A3D28);

  /// Amber – warnings, pending states.
  static const Color warning = Color(0xFFE8A83A);
  static const Color warningMuted = Color(0xFF3D2D0A);

  /// Deep muted red – errors, cancellations.
  static const Color error = Color(0xFFBF4A4A);
  static const Color errorMuted = Color(0xFF3D1A1A);

  /// Steel blue – informational.
  static const Color info = Color(0xFF4A8FC0);
  static const Color infoMuted = Color(0xFF0F2535);

  // ── Gradients ──────────────────────────────────────────────────────────────
  /// Primary gradient for buttons, marks, and feature accents.
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4AE52), Color(0xFFC8A84B), Color(0xFF9A7A28)],
    stops: [0.0, 0.5, 1.0],
  );

  /// Horizontal gold shine – used for buttons at full width.
  static const LinearGradient goldShine = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF9A7A28), Color(0xFFD4AE52), Color(0xFFC8A84B), Color(0xFF9A7A28)],
    stops: [0.0, 0.35, 0.65, 1.0],
  );

  /// Very subtle warm-dark card gradient.
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C1A17), Color(0xFF151310)],
  );

  /// Deep gold-tinted surface – featured cards, promo banners.
  static const LinearGradient goldSurface = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E1A0C), Color(0xFF1A1609), Color(0xFF0F0D06)],
  );

  /// Scaffold: rich near-black, slight warm bias at top.
  static const LinearGradient scaffoldGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0F0D0A), Color(0xFF0B0A08)],
  );

  // ── Shadows ────────────────────────────────────────────────────────────────
  /// Signature gold glow for primary elements (logo, buttons, featured cards).
  static List<BoxShadow> get goldGlow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.28),
          blurRadius: 24,
          spreadRadius: -2,
        ),
      ];

  /// Soft gold glow – subtler version for smaller elements.
  static List<BoxShadow> get goldGlowSoft => [
        BoxShadow(
          color: primary.withValues(alpha: 0.18),
          blurRadius: 16,
          spreadRadius: -4,
        ),
      ];

  /// Standard card shadow – depth without harsh contrast.
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 20,
          offset: const Offset(0, 4),
          spreadRadius: -2,
        ),
      ];

  /// Featured card shadow – deeper lift.
  static List<BoxShadow> get cardShadowLg => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.5),
          blurRadius: 32,
          offset: const Offset(0, 8),
          spreadRadius: -4,
        ),
      ];

  // ── Useful opacities ───────────────────────────────────────────────────────
  static Color primaryWith(double opacity) =>
      primary.withValues(alpha: opacity);
  static Color surfaceWith(double opacity) =>
      surface.withValues(alpha: opacity);
}
