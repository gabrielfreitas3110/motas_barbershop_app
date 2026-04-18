import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppListTile — premium list item replacing ListTile
// ═══════════════════════════════════════════════════════════════════════════
class AppListTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showChevron;
  final bool showDivider;
  final EdgeInsetsGeometry? padding;

  const AppListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.showChevron = true,
    this.showDivider = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            splashColor: AppColors.primary.withValues(alpha: 0.05),
            highlightColor: AppColors.primary.withValues(alpha: 0.03),
            child: Padding(
              padding: padding ??
                  const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spaceSm,
                    vertical: AppDimensions.spaceSm + 2,
                  ),
              child: Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: AppDimensions.spaceMd),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: AppTextStyles.bodyLarge),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(subtitle!, style: AppTextStyles.bodySmall),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spaceSm),
                  if (trailing != null)
                    trailing!
                  else if (showChevron && onTap != null)
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.textDisabled,
                      size: 20,
                    ),
                ],
              ),
            ),
          ),
        ),
        if (showDivider)
          const Divider(
            color: AppColors.divider,
            height: 1,
            thickness: AppDimensions.borderThin,
            indent: AppDimensions.spaceMd,
          ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppSettingsItem — settings tile with icon box + label + chevron
// ═══════════════════════════════════════════════════════════════════════════
class AppSettingsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;

  const AppSettingsItem({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final iColor = iconColor ?? AppColors.textSecondary;

    return AppListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
              color: AppColors.border, width: AppDimensions.borderThin),
        ),
        child: Icon(icon, color: iColor, size: AppDimensions.iconSm),
      ),
      title: label,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
      showChevron: trailing == null,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppAvatarTile — list tile with a circular avatar/initial
// ═══════════════════════════════════════════════════════════════════════════
class AppAvatarTile extends StatelessWidget {
  final String initials;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final double avatarSize;
  final bool isGold;

  const AppAvatarTile({
    super.key,
    required this.initials,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.avatarSize = AppDimensions.avatarMd,
    this.isGold = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppListTile(
      leading: Container(
        width: avatarSize,
        height: avatarSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isGold ? AppColors.goldGradient : null,
          color: isGold ? null : AppColors.surfaceHighest,
          border: isGold
              ? null
              : Border.all(
                  color: AppColors.border,
                  width: AppDimensions.borderThin),
        ),
        child: Center(
          child: Text(
            initials,
            style: AppTextStyles.labelMedium.copyWith(
              color: isGold ? AppColors.onPrimary : AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
    );
  }
}
