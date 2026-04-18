import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppCard — standard surface card
// ═══════════════════════════════════════════════════════════════════════════
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool hasBorder;
  final bool hasGoldBorder;
  final bool hasShadow;
  final double? width;
  final double? height;
  final Color? color;
  final Gradient? gradient;
  final BorderRadius? borderRadius;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.hasBorder = true,
    this.hasGoldBorder = false,
    this.hasShadow = false,
    this.width,
    this.height,
    this.color,
    this.gradient,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius =
        borderRadius ?? BorderRadius.circular(AppDimensions.radiusLg);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: gradient ??
              (color == null ? AppColors.cardGradient : null),
          color: color,
          borderRadius: radius,
          border: Border.all(
            color: hasGoldBorder
                ? AppColors.primary.withValues(alpha: 0.55)
                : hasBorder
                    ? AppColors.border
                    : Colors.transparent,
            width: hasGoldBorder
                ? AppDimensions.borderNormal
                : AppDimensions.borderThin,
          ),
          boxShadow: hasShadow ? AppColors.cardShadow : null,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              splashColor: onTap != null
                  ? AppColors.primary.withValues(alpha: 0.06)
                  : Colors.transparent,
              highlightColor: onTap != null
                  ? AppColors.primary.withValues(alpha: 0.04)
                  : Colors.transparent,
              borderRadius: radius,
              child: Padding(
                padding: padding ??
                    const EdgeInsets.all(AppDimensions.cardPadding),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppGoldCard — premium gold-tinted surface for featured content
// ═══════════════════════════════════════════════════════════════════════════
class AppGoldCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool showGlow;

  const AppGoldCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.showGlow = true,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppDimensions.radiusLg);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.goldSurface,
          borderRadius: radius,
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.45),
            width: AppDimensions.borderNormal,
          ),
          boxShadow: showGlow ? AppColors.goldGlowSoft : null,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              splashColor: AppColors.primary.withValues(alpha: 0.08),
              highlightColor: AppColors.primary.withValues(alpha: 0.04),
              borderRadius: radius,
              child: Padding(
                padding: padding ??
                    const EdgeInsets.all(AppDimensions.cardPaddingLg),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppElevatedCard — deepest elevation, used for popovers / sheets
// ═══════════════════════════════════════════════════════════════════════════
class AppElevatedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const AppElevatedCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          padding ?? const EdgeInsets.all(AppDimensions.cardPaddingLg),
      decoration: BoxDecoration(
        color: AppColors.surfaceHighest,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(
            color: AppColors.border, width: AppDimensions.borderThin),
        boxShadow: AppColors.cardShadowLg,
      ),
      child: child,
    );
  }
}
