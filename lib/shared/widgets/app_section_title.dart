import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

/// Section divider with ALL-CAPS gold label.
///
/// ```dart
/// AppSectionTitle('NOSSOS SERVIÇOS')
/// AppSectionTitle('PRÓXIMOS', trailing: AppGhostButton('Ver todos', ...))
/// ```
class AppSectionTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final bool showDot;
  final EdgeInsetsGeometry? padding;

  const AppSectionTitle(
    this.title, {
    super.key,
    this.trailing,
    this.showDot = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          padding ?? const EdgeInsets.only(bottom: AppDimensions.spaceSm),
      child: Row(
        children: [
          if (showDot) ...[
            Container(
              width: 3,
              height: 14,
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius:
                    BorderRadius.circular(AppDimensions.radiusFull),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: AppTextStyles.sectionLabel,
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Decorative horizontal divider with centered text — for auth screens.
class AppDividerLabel extends StatelessWidget {
  final String label;

  const AppDividerLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: AppColors.divider, thickness: 0.5),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceMd),
          child: Text(
            label.toUpperCase(),
            style: AppTextStyles.overline,
          ),
        ),
        const Expanded(
          child: Divider(color: AppColors.divider, thickness: 0.5),
        ),
      ],
    );
  }
}
