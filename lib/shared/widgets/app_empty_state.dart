import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';
import 'app_primary_button.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppEmptyState — generic empty / placeholder screen
// ═══════════════════════════════════════════════════════════════════════════
class AppEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double iconSize;

  const AppEmptyState({
    super.key,
    this.icon = Icons.inbox_outlined,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.iconSize = 52,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.spaceXxxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: iconSize + 32,
              height: iconSize + 32,
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                shape: BoxShape.circle,
                border: Border.all(
                    color: AppColors.border,
                    width: AppDimensions.borderThin),
              ),
              child: Icon(
                icon,
                color: AppColors.textDisabled,
                size: iconSize * 0.65,
              ),
            ).animate().scale(
                  begin: const Offset(0.7, 0.7),
                  duration: 400.ms,
                  curve: Curves.easeOutBack,
                ),

            const SizedBox(height: AppDimensions.spaceLg),

            Text(
              title,
              style: AppTextStyles.titleMedium,
              textAlign: TextAlign.center,
            ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.15),

            if (subtitle != null) ...[
              const SizedBox(height: AppDimensions.spaceSm),
              Text(
                subtitle!,
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ).animate(delay: 150.ms).fadeIn(),
            ],

            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppDimensions.spaceXl),
              AppPrimaryButton(
                label: actionLabel!,
                onPressed: onAction,
                width: 200,
                height: AppDimensions.buttonHeightSm,
              ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.2),
            ],
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppErrorState — failed data / network error
// ═══════════════════════════════════════════════════════════════════════════
class AppErrorState extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;

  const AppErrorState({super.key, this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return AppEmptyState(
      icon: Icons.error_outline_rounded,
      title: 'Algo deu errado',
      subtitle: message ?? 'Não conseguimos carregar as informações. Tente novamente.',
      actionLabel: onRetry != null ? 'Tentar novamente' : null,
      onAction: onRetry,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppLoadingState — full-screen centered loading
// ═══════════════════════════════════════════════════════════════════════════
class AppLoadingState extends StatelessWidget {
  final String? message;

  const AppLoadingState({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.primary,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: AppDimensions.spaceMd),
            Text(message!, style: AppTextStyles.caption),
          ],
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppShimmer — skeleton loading block
// ═══════════════════════════════════════════════════════════════════════════
class AppShimmer extends StatelessWidget {
  final double width;
  final double height;
  final double? borderRadius;

  const AppShimmer({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(
            borderRadius ?? AppDimensions.radiusMd),
      ),
    )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(
          duration: 1400.ms,
          color: AppColors.primary.withValues(alpha: 0.06),
          delay: 300.ms,
        );
  }
}

/// Convenience row of shimmer blocks.
class AppShimmerCard extends StatelessWidget {
  final double height;
  const AppShimmerCard({super.key, this.height = 88});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      height: height,
      borderRadius: AppDimensions.radiusLg,
    );
  }
}
