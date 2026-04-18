import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../domain/models/appointment_model.dart';
import '../../../domain/models/dashboard_metric.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_logo.dart';
import '../../../shared/widgets/status_badge.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allAppts = ref.watch(allAppointmentsProvider);
    final todayAppts = ref.watch(todayAllAppointmentsProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.scaffold,
            floating: true,
            leading: const Padding(
                padding: EdgeInsets.only(left: 16),
                child: AppLogo(size: 36)),
            leadingWidth: 56,
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded,
                    color: AppColors.textPrimary),
              ),
              const SizedBox(width: 8),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenHorizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text('Dashboard', style: AppTextStyles.displaySmall)
                      .animate()
                      .fadeIn(duration: 400.ms),
                  const SizedBox(height: 4),
                  Text(AppFormatters.fullDate(DateTime.now()),
                          style: AppTextStyles.bodyMedium)
                      .animate(delay: 100.ms)
                      .fadeIn(),
                  const SizedBox(height: 24),

                  // KPI grid
                  _MetricsGrid(metrics: MockData.adminMetrics)
                      .animate(delay: 150.ms)
                      .fadeIn()
                      .slideY(begin: 0.1),

                  const SizedBox(height: 28),

                  Text('FATURAMENTO MENSAL', style: AppTextStyles.goldLabel)
                      .animate(delay: 250.ms)
                      .fadeIn(),
                  const SizedBox(height: 12),

                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Últimos 6 meses',
                                style: AppTextStyles.titleSmall),
                            Text('R\$ 61.700',
                                style:
                                    AppTextStyles.price.copyWith(fontSize: 14)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _BarChart(),
                      ],
                    ),
                  ).animate(delay: 300.ms).fadeIn(),

                  const SizedBox(height: 28),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('AGENDAMENTOS HOJE',
                          style: AppTextStyles.goldLabel),
                      todayAppts.when(
                        data: (t) => Text('${t.length}',
                            style: AppTextStyles.bodySmall
                                .copyWith(color: AppColors.primary)),
                        loading: () => const SizedBox(),
                        error: (_, __) => const SizedBox(),
                      ),
                    ],
                  ).animate(delay: 350.ms).fadeIn(),
                  const SizedBox(height: 12),

                  todayAppts.when(
                    data: (list) => Column(
                      children: [
                        for (int i = 0; i < list.take(5).length; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _AdminApptRow(appointment: list[i])
                                .animate(delay: (i * 60 + 400).ms)
                                .fadeIn(),
                          ),
                      ],
                    ),
                    loading: () => _shimmer(200),
                    error: (_, __) => const SizedBox(),
                  ),

                  const SizedBox(height: 28),

                  Text('PERFORMANCE DOS BARBEIROS',
                          style: AppTextStyles.goldLabel)
                      .animate(delay: 600.ms)
                      .fadeIn(),
                  const SizedBox(height: 12),

                  allAppts.when(
                    data: (all) => Column(
                      children: MockData.barbers
                          .map((b) {
                            final cuts = all
                                .where((a) =>
                                    a.involvesBarber(b.id) &&
                                    a.status ==
                                        AppointmentStatus.completed)
                                .length;
                            final revenue = all
                                .where((a) =>
                                    a.involvesBarber(b.id) &&
                                    a.status ==
                                        AppointmentStatus.completed)
                                .fold<double>(
                                    0,
                                    (s, a) =>
                                        s +
                                        a.lines
                                            .where((l) => l.barberId == b.id)
                                            .fold<double>(
                                                0, (x, l) => x + l.price));
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _BarberPerfCard(
                                name: b.name,
                                cuts: cuts,
                                revenue: revenue,
                                rating: b.rating,
                                initials: b.initials,
                              ),
                            );
                          })
                          .toList(),
                    ),
                    loading: () => _shimmer(200),
                    error: (_, __) => const SizedBox(),
                  ).animate(delay: 650.ms).fadeIn(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _shimmer(double h) => Container(
        height: h,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        ),
      );
}

// ── Metrics Grid ──────────────────────────────────────────────────────────────
class _MetricsGrid extends StatelessWidget {
  final List<DashboardMetric> metrics;
  const _MetricsGrid({required this.metrics});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.55,
      ),
      itemCount: metrics.length,
      itemBuilder: (_, i) => _MetricCard(metric: metrics[i]),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final DashboardMetric metric;
  const _MetricCard({required this.metric});

  @override
  Widget build(BuildContext context) {
    final trendColor =
        metric.trend.isPositive ? AppColors.success : AppColors.error;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(metric.icon, color: AppColors.primary, size: 20),
              if (metric.trendLabel.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: trendColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(metric.trendLabel,
                      style: AppTextStyles.caption.copyWith(
                          color: trendColor, fontWeight: FontWeight.w700)),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(metric.value,
              style: AppTextStyles.titleLarge
                  .copyWith(color: AppColors.textPrimary)),
          const SizedBox(height: 2),
          Text(metric.label, style: AppTextStyles.caption),
          if (metric.subtitle != null)
            Text(metric.subtitle!,
                style: AppTextStyles.caption
                    .copyWith(color: AppColors.textDisabled)),
        ],
      ),
    );
  }
}

class _BarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = MockData.monthlyRevenue;
    final maxValue = data
        .map((d) => d['value'] as double)
        .reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 100,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: data.map((d) {
          final value = d['value'] as double;
          final isLast = data.last == d;
          final ratio = value / maxValue;
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                width: 32,
                height: 80 * ratio,
                decoration: BoxDecoration(
                  gradient: isLast ? AppColors.goldGradient : null,
                  color: isLast ? null : AppColors.surfaceHighest,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(6),
                  ),
                  border: isLast
                      ? null
                      : Border.all(
                          color: AppColors.border, width: 0.5),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                d['month'] as String,
                style: AppTextStyles.caption.copyWith(
                  color: isLast
                      ? AppColors.primary
                      : AppColors.textDisabled,
                  fontWeight:
                      isLast ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _AdminApptRow extends StatelessWidget {
  final AppointmentModel appointment;
  const _AdminApptRow({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Text(AppFormatters.time(appointment.scheduledAt),
              style: AppTextStyles.labelMedium
                  .copyWith(color: AppColors.primary)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.clientName, style: AppTextStyles.titleSmall),
                Text(
                    '${appointment.barberName} · ${appointment.serviceName}',
                    style: AppTextStyles.caption),
              ],
            ),
          ),
          StatusBadge(status: appointment.status),
        ],
      ),
    );
  }
}

class _BarberPerfCard extends StatelessWidget {
  final String name, initials;
  final int cuts;
  final double revenue, rating;

  const _BarberPerfCard({
    required this.name,
    required this.cuts,
    required this.revenue,
    required this.rating,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
                gradient: AppColors.goldGradient, shape: BoxShape.circle),
            child: Center(
              child: Text(initials,
                  style: AppTextStyles.labelMedium
                      .copyWith(color: AppColors.onPrimary)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles.titleSmall),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: AppColors.primary, size: 12),
                    const SizedBox(width: 3),
                    Text('$rating',
                        style: AppTextStyles.caption
                            .copyWith(color: AppColors.primary)),
                    const SizedBox(width: 12),
                    Text('$cuts cortes', style: AppTextStyles.caption),
                  ],
                ),
              ],
            ),
          ),
          Text(AppFormatters.currency(revenue),
              style: AppTextStyles.priceSmall),
        ],
      ),
    );
  }
}
