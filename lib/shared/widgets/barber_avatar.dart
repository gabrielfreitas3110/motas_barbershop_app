import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';
import '../../domain/models/barber_model.dart';

class BarberAvatar extends StatelessWidget {
  final BarberModel barber;
  final double size;
  final bool showName;
  final bool showRating;
  final bool isSelected;
  final VoidCallback? onTap;

  const BarberAvatar({
    super.key,
    required this.barber,
    this.size = AppDimensions.avatarLg,
    this.showName = false,
    this.showRating = false,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final avatar = GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isSelected ? AppColors.goldGradient : null,
          color: isSelected ? null : AppColors.surfaceElevated,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected
                ? AppDimensions.borderMedium
                : AppDimensions.borderNormal,
          ),
          boxShadow: isSelected ? AppColors.goldGlow : null,
        ),
        child: Center(
          child: Text(
            barber.initials,
            style: AppTextStyles.titleMedium.copyWith(
              fontSize: size * 0.35,
              color: isSelected ? AppColors.onPrimary : AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );

    if (!showName && !showRating) return avatar;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        avatar,
        if (showName) ...[
          const SizedBox(height: 6),
          SizedBox(
            width: size + 16,
            child: Text(
              barber.name.split(' ').first,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.labelMedium.copyWith(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            ),
          ),
        ],
        if (showRating) ...[
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star_rounded,
                  size: 11, color: AppColors.primary),
              const SizedBox(width: 2),
              Text(
                barber.rating.toStringAsFixed(1),
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
