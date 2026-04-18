import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';
import '../../domain/models/appointment_model.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppTag — small label chip with semantic color variants
// ═══════════════════════════════════════════════════════════════════════════
enum AppTagVariant { gold, success, error, warning, info, neutral }

class AppTag extends StatelessWidget {
  final String label;
  final AppTagVariant variant;
  final IconData? icon;
  final VoidCallback? onTap;

  const AppTag(
    this.label, {
    super.key,
    this.variant = AppTagVariant.neutral,
    this.icon,
    this.onTap,
  });

  const AppTag.gold(this.label, {super.key, this.icon, this.onTap})
      : variant = AppTagVariant.gold;
  const AppTag.success(this.label, {super.key, this.icon, this.onTap})
      : variant = AppTagVariant.success;
  const AppTag.error(this.label, {super.key, this.icon, this.onTap})
      : variant = AppTagVariant.error;
  const AppTag.warning(this.label, {super.key, this.icon, this.onTap})
      : variant = AppTagVariant.warning;
  const AppTag.info(this.label, {super.key, this.icon, this.onTap})
      : variant = AppTagVariant.info;

  @override
  Widget build(BuildContext context) {
    final (fg, bg, border) = switch (variant) {
      AppTagVariant.gold => (
          AppColors.primary,
          AppColors.primary.withValues(alpha: 0.14),
          AppColors.primary.withValues(alpha: 0.35),
        ),
      AppTagVariant.success => (
          AppColors.success,
          AppColors.successMuted,
          AppColors.success.withValues(alpha: 0.35),
        ),
      AppTagVariant.error => (
          AppColors.error,
          AppColors.errorMuted,
          AppColors.error.withValues(alpha: 0.35),
        ),
      AppTagVariant.warning => (
          AppColors.warning,
          AppColors.warningMuted,
          AppColors.warning.withValues(alpha: 0.35),
        ),
      AppTagVariant.info => (
          AppColors.info,
          AppColors.infoMuted,
          AppColors.info.withValues(alpha: 0.35),
        ),
      AppTagVariant.neutral => (
          AppColors.textSecondary,
          AppColors.surfaceElevated,
          AppColors.border,
        ),
    };

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceSm,
            vertical: AppDimensions.spaceXs + 1),
        decoration: BoxDecoration(
          color: bg,
          borderRadius:
              BorderRadius.circular(AppDimensions.radiusFull),
          border: Border.all(color: border, width: AppDimensions.borderThin),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, color: fg, size: 10),
              const SizedBox(width: 4),
            ],
            Text(
              label.toUpperCase(),
              style: AppTextStyles.tagText.copyWith(color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// StatusBadge — maps AppointmentStatus → AppTag
// ═══════════════════════════════════════════════════════════════════════════
class StatusBadge extends StatelessWidget {
  final AppointmentStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final variant = switch (status) {
      AppointmentStatus.scheduled => AppTagVariant.warning,
      AppointmentStatus.confirmed => AppTagVariant.gold,
      AppointmentStatus.inProgress => AppTagVariant.info,
      AppointmentStatus.completed => AppTagVariant.success,
      AppointmentStatus.cancelled => AppTagVariant.error,
      AppointmentStatus.noShow => AppTagVariant.neutral,
    };
    return AppTag(status.label, variant: variant);
  }
}
