import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';
import '../../domain/models/dashboard_metric.dart';
import 'app_card.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppStatCard — metric/KPI display card
// ═══════════════════════════════════════════════════════════════════════════
class AppStatCard extends StatelessWidget {
  final String label;
  final String value;
  final String? subtitle;
  final IconData icon;
  final MetricTrend trend;
  final String? trendLabel;
  final Color? iconColor;
  final bool isGold;

  const AppStatCard({
    super.key,
    required this.label,
    required this.value,
    this.subtitle,
    required this.icon,
    this.trend = MetricTrend.neutral,
    this.trendLabel,
    this.iconColor,
    this.isGold = false,
  });

  factory AppStatCard.fromMetric(DashboardMetric m) => AppStatCard(
        label: m.label,
        value: m.value,
        subtitle: m.subtitle,
        icon: m.icon,
        trend: m.trend,
        trendLabel: m.trendLabel.isNotEmpty ? m.trendLabel : null,
      );

  @override
  Widget build(BuildContext context) {
    final iColor = iconColor ?? AppColors.primary;
    final trendColor = trend.isPositive
        ? AppColors.success
        : trend == MetricTrend.down
            ? AppColors.error
            : AppColors.textDisabled;

    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon with surface background
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                ),
                child: Icon(icon, color: iColor, size: 18),
              ),
              // Trend badge
              if (trendLabel != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: trendColor.withValues(alpha: 0.14),
                    borderRadius:
                        BorderRadius.circular(AppDimensions.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(trend.icon, color: trendColor, size: 10),
                      const SizedBox(width: 2),
                      Text(
                        trendLabel!,
                        style: AppTextStyles.tagText
                            .copyWith(color: trendColor),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.spaceMd),
          Text(value, style: AppTextStyles.metricSmall),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
          if (subtitle != null) ...[
            const SizedBox(height: 1),
            Text(subtitle!,
                style: AppTextStyles.caption.copyWith(
                    color: AppColors.textDisabled.withValues(alpha: 0.7))),
          ],
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppMiniStat — compact inline stat (e.g. in profile headers)
// ═══════════════════════════════════════════════════════════════════════════
class AppMiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const AppMiniStat({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: AppTextStyles.titleLarge.copyWith(
            color: valueColor ?? AppColors.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppStatsRow — horizontal row of AppMiniStat with dividers
// ═══════════════════════════════════════════════════════════════════════════
class AppStatsRow extends StatelessWidget {
  final List<({String label, String value})> stats;

  const AppStatsRow({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (int i = 0; i < stats.length; i++) {
      final s = stats[i];
      items.add(Expanded(
        child: AppMiniStat(label: s.label, value: s.value),
      ));
      if (i < stats.length - 1) {
        items.add(Container(
          width: 1,
          height: 32,
          color: AppColors.divider,
        ));
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: items,
    );
  }
}
