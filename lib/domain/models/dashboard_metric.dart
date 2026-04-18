import 'package:flutter/material.dart';

enum MetricTrend { up, down, neutral }

extension MetricTrendIcon on MetricTrend {
  IconData get icon => switch (this) {
        MetricTrend.up => Icons.trending_up_rounded,
        MetricTrend.down => Icons.trending_down_rounded,
        MetricTrend.neutral => Icons.trending_flat_rounded,
      };

  bool get isPositive => this == MetricTrend.up;
}

/// Generic metric card displayed on admin/barber dashboards.
class DashboardMetric {
  final String id;
  final String label;
  final String value;
  final String? subtitle;
  final IconData icon;
  final MetricTrend trend;
  final String trendLabel;
  final double? numericValue;

  const DashboardMetric({
    required this.id,
    required this.label,
    required this.value,
    this.subtitle,
    required this.icon,
    this.trend = MetricTrend.neutral,
    this.trendLabel = '',
    this.numericValue,
  });

  DashboardMetric copyWith({
    String? id,
    String? label,
    String? value,
    String? subtitle,
    IconData? icon,
    MetricTrend? trend,
    String? trendLabel,
    double? numericValue,
  }) {
    return DashboardMetric(
      id: id ?? this.id,
      label: label ?? this.label,
      value: value ?? this.value,
      subtitle: subtitle ?? this.subtitle,
      icon: icon ?? this.icon,
      trend: trend ?? this.trend,
      trendLabel: trendLabel ?? this.trendLabel,
      numericValue: numericValue ?? this.numericValue,
    );
  }
}
