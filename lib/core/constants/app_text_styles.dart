import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Design-system typography tokens.
///
/// Three-font system:
///   • Playfair Display → brand / display (luxury serif)
///   • Montserrat       → UI chrome (titles, labels, buttons)
///   • Inter            → body / data (readable sans-serif)
abstract final class AppTextStyles {
  // ── Display – Playfair Display ─────────────────────────────────────────────
  static TextStyle get displayLarge => GoogleFonts.playfairDisplay(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: 0.5,
        height: 1.15,
      );

  static TextStyle get displayMedium => GoogleFonts.playfairDisplay(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: 0.3,
        height: 1.2,
      );

  static TextStyle get displaySmall => GoogleFonts.playfairDisplay(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: 0.2,
        height: 1.25,
      );

  /// Brand name in header/splash — larger weight.
  static TextStyle get brand => GoogleFonts.playfairDisplay(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: 1.0,
        height: 1.2,
      );

  // ── Titles – Montserrat ────────────────────────────────────────────────────
  static TextStyle get titleLarge => GoogleFonts.montserrat(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: 0.15,
      );

  static TextStyle get titleMedium => GoogleFonts.montserrat(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: 0.15,
      );

  static TextStyle get titleSmall => GoogleFonts.montserrat(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: 0.1,
      );

  // ── Body – Inter ───────────────────────────────────────────────────────────
  static TextStyle get bodyLarge => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.55,
      );

  static TextStyle get bodyMedium => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.5,
      );

  static TextStyle get bodySmall => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.45,
      );

  // ── Labels – Montserrat ────────────────────────────────────────────────────
  static TextStyle get labelLarge => GoogleFonts.montserrat(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        letterSpacing: 0.4,
      );

  static TextStyle get labelMedium => GoogleFonts.montserrat(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
        letterSpacing: 0.4,
      );

  static TextStyle get labelSmall => GoogleFonts.montserrat(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: AppColors.textSecondary,
        letterSpacing: 0.6,
      );

  // ── Section headers ────────────────────────────────────────────────────────
  /// ALL-CAPS Montserrat for section titles (gold).
  static TextStyle get sectionLabel => GoogleFonts.montserrat(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 1.8,
        height: 1.0,
      );

  /// Wider tracking for decorative divider text.
  static TextStyle get overline => GoogleFonts.montserrat(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: AppColors.textDisabled,
        letterSpacing: 2.5,
      );

  // ── Special ────────────────────────────────────────────────────────────────
  /// Gold label — section titles, metadata.
  static TextStyle get goldLabel => GoogleFonts.montserrat(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 1.6,
      );

  /// Primary price — large and prominent.
  static TextStyle get price => GoogleFonts.montserrat(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 0.2,
        height: 1.0,
      );

  /// Secondary price — inline, inside cards.
  static TextStyle get priceSmall => GoogleFonts.montserrat(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 0.1,
        height: 1.0,
      );

  /// Strike-through original price.
  static TextStyle get priceOriginal => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textDisabled,
        decoration: TextDecoration.lineThrough,
        height: 1.0,
      );

  /// Footer / hint text — least prominent.
  static TextStyle get caption => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: AppColors.textDisabled,
        letterSpacing: 0.2,
        height: 1.4,
      );

  /// Button text style — used inside AppPrimaryButton / Secondary.
  static TextStyle get buttonLabel => GoogleFonts.montserrat(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
        height: 1.0,
      );

  /// Navigation item label.
  static TextStyle get navLabel => GoogleFonts.montserrat(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        height: 1.0,
      );

  /// Numeric / metric — bold Montserrat for dashboards.
  static TextStyle get metric => GoogleFonts.montserrat(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
        height: 1.0,
      );

  static TextStyle get metricSmall => GoogleFonts.montserrat(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: -0.3,
        height: 1.0,
      );

  // ── Tag / Badge text ───────────────────────────────────────────────────────
  static TextStyle get tagText => GoogleFonts.montserrat(
        fontSize: 9,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.0,
        height: 1.0,
      );
}
