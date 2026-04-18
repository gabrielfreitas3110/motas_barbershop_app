import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/models/appointment_model.dart';

class StatusBadge extends StatelessWidget {
  final AppointmentStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (color, bg) = switch (status) {
      AppointmentStatus.scheduled => (AppColors.warning, AppColors.warning.withValues(alpha: 0.15)),
      AppointmentStatus.confirmed => (AppColors.primary, AppColors.primary.withValues(alpha: 0.15)),
      AppointmentStatus.inProgress => (const Color(0xFF4B9EFF), const Color(0xFF4B9EFF).withValues(alpha: 0.15)),
      AppointmentStatus.completed => (AppColors.success, AppColors.success.withValues(alpha: 0.15)),
      AppointmentStatus.cancelled => (AppColors.error, AppColors.error.withValues(alpha: 0.15)),
      AppointmentStatus.noShow => (AppColors.textDisabled, AppColors.surfaceElevated),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingSm,
        vertical: AppConstants.spacingXs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppConstants.radiusCircle),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 0.5),
      ),
      child: Text(
        status.label.toUpperCase(),
        style: AppTextStyles.labelSmall.copyWith(color: color, fontSize: 9),
      ),
    );
  }
}
