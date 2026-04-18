import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppPrimaryButton — gold gradient, primary action
// ═══════════════════════════════════════════════════════════════════════════
class AppPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final double? width;
  final double height;
  final bool isSmall;

  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
    this.width,
    this.height = AppDimensions.buttonHeight,
    this.isSmall = false,
  });

  /// Small pill variant (fits inline in cards, etc.)
  const AppPrimaryButton.small({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
    this.width,
  })  : height = AppDimensions.buttonHeightSm,
        isSmall = true;

  bool get _isEnabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isEnabled
          ? () {
              HapticFeedback.lightImpact();
              onPressed!();
            }
          : null,
      child: AnimatedContainer(
        duration: AppDimensions.animFast.ms,
        width: width ?? double.infinity,
        height: height,
        decoration: BoxDecoration(
          gradient: _isEnabled ? AppColors.goldShine : null,
          color: _isEnabled ? null : AppColors.surfaceElevated,
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusMd),
          boxShadow: _isEnabled ? AppColors.goldGlow : null,
          border: _isEnabled
              ? null
              : Border.all(
                  color: AppColors.border,
                  width: AppDimensions.borderThin,
                ),
        ),
        child: Center(child: _buildContent()),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: _isEnabled ? AppColors.onPrimary : AppColors.textDisabled,
        ),
      );
    }
    final textColor =
        _isEnabled ? AppColors.onPrimary : AppColors.textDisabled;
    final style =
        AppTextStyles.buttonLabel.copyWith(color: textColor, fontSize: isSmall ? 12 : 14);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leadingIcon != null) ...[
          Icon(leadingIcon,
              color: textColor, size: isSmall ? 14 : AppDimensions.iconSm),
          const SizedBox(width: 8),
        ],
        Text(label.toUpperCase(), style: style),
        if (trailingIcon != null) ...[
          const SizedBox(width: 8),
          Icon(trailingIcon,
              color: textColor, size: isSmall ? 14 : AppDimensions.iconSm),
        ],
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppSecondaryButton — outlined gold border, transparent fill
// ═══════════════════════════════════════════════════════════════════════════
class AppSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final double? width;
  final double height;

  const AppSecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
    this.width,
    this.height = AppDimensions.buttonHeight,
  });

  bool get _isEnabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isEnabled
          ? () {
              HapticFeedback.selectionClick();
              onPressed!();
            }
          : null,
      child: AnimatedContainer(
        duration: AppDimensions.animFast.ms,
        width: width ?? double.infinity,
        height: height,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
            color: _isEnabled ? AppColors.primary : AppColors.textDisabled,
            width: AppDimensions.borderNormal,
          ),
        ),
        child: Center(child: _buildContent()),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
            strokeWidth: 2.5, color: AppColors.primary),
      );
    }
    final color = _isEnabled ? AppColors.primary : AppColors.textDisabled;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leadingIcon != null) ...[
          Icon(leadingIcon, color: color, size: AppDimensions.iconSm),
          const SizedBox(width: 8),
        ],
        Text(
          label.toUpperCase(),
          style: AppTextStyles.buttonLabel.copyWith(color: color),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: 8),
          Icon(trailingIcon, color: color, size: AppDimensions.iconSm),
        ],
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppGhostButton — no border, no background, minimal presence
// ═══════════════════════════════════════════════════════════════════════════
class AppGhostButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? leadingIcon;
  final Color? color;
  final double? fontSize;

  const AppGhostButton({
    super.key,
    required this.label,
    this.onPressed,
    this.leadingIcon,
    this.color,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.textSecondary;
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceSm,
            vertical: AppDimensions.spaceXs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, color: c, size: 15),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: AppTextStyles.labelMedium.copyWith(
                color: c,
                fontSize: fontSize ?? 12,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppIconButton — round icon button with surface fill
// ═══════════════════════════════════════════════════════════════════════════
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final Color? iconColor;
  final Color? backgroundColor;
  final bool hasBorder;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = 44,
    this.iconColor,
    this.backgroundColor,
    this.hasBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.surfaceElevated,
          shape: BoxShape.circle,
          border: hasBorder
              ? Border.all(color: AppColors.border, width: AppDimensions.borderThin)
              : null,
        ),
        child: Icon(
          icon,
          color: iconColor ?? AppColors.textSecondary,
          size: size * 0.42,
        ),
      ),
    );
  }
}
