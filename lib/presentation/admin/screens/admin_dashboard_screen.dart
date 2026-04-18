import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../domain/models/appointment_model.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/app_logo.dart';
import '../../common/widgets/status_badge.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final allAppts = ref.watch(allAppointmentsProvider);
    final todayAppts = ref.watch(todayAllAppointmentsProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.scaffold,
            floating: true,
            leading: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: const AppLogo(size: 36),
            ),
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),

                  Text(
                    'Dashboard',
                    style: AppTextStyles.displaySmall,
                  ).animate().fadeIn(duration: 400.ms),

                  const SizedBox(height: 4),
                  Text(
                    AppFormatters.fullDate(DateTime.now()),
                    style: AppTextStyles.bodyMedium,
                  ).animate(delay: 100.ms).fadeIn(),

                  const SizedBox(height: 24),

                  // ── KPI cards ─────────────────────────────────────────────
                  allAppts.when(
                    data: (all) {
                      final totalRevenue = all
                          .where((a) =>
                              a.status == AppointmentStatus.completed)
                          .fold<double>(0, (s, a) => s + a.servicePrice);
                      final thisMonth = all
                          .where((a) =>
                              a.status == AppointmentStatus.completed &&
                              a.scheduledAt.month ==
                                  DateTime.now().month)
                          .length;
                      return Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _KpiCard(
                                  icon: Icons.attach_money_rounded,
                                  label: 'Faturamento total',
                                  value: AppFormatters.currency(totalRevenue),
                                  trend: '+18%',
                                  positive: true,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _KpiCard(
                                  icon: Icons.content_cut_rounded,
                                  label: 'Cortes este mês',
                                  value: '$thisMonth',
                                  trend: '+12%',
                                  positive: true,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _KpiCard(
                                  icon: Icons.people_outline_rounded,
                                  label: 'Clientes ativos',
                                  value: '${MockData.clients.length}',
                                  trend: '+5',
                                  positive: true,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _KpiCard(
                                  icon: Icons.star_rounded,
                                  label: 'Nota média',
                                  value: '4.9',
                                  trend: '↑',
                                  positive: true,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                    loading: () => _shimmer(height: 180),
                    error: (_, __) => const SizedBox(),
                  ).animate(delay: 150.ms).fadeIn(),

                  const SizedBox(height: 28),

                  // ── Revenue chart ─────────────────────────────────────────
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
                                style: AppTextStyles.price
                                    .copyWith(fontSize: 14)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _BarChart(),
                      ],
                    ),
                  ).animate(delay: 300.ms).fadeIn(),

                  const SizedBox(height: 28),

                  // ── Today's appointments ──────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('AGENDAMENTOS HOJE', style: AppTextStyles.goldLabel),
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
                            child: _AdminAppointmentRow(appointment: list[i])
                                .animate(delay: (i * 60 + 400).ms)
                                .fadeIn(),
                          ),
                      ],
                    ),
                    loading: () => _shimmer(height: 200),
                    error: (_, __) => const SizedBox(),
                  ),

                  const SizedBox(height: 28),

                  // ── Barbers performance ────────────────────────────────────
                  Text('PERFORMANCE DOS BARBEIROS',
                          style: AppTextStyles.goldLabel)
                      .animate(delay: 600.ms)
                      .fadeIn(),

                  const SizedBox(height: 12),

                  allAppts.when(
                    data: (all) {
                      return Column(
                        children: MockData.barbers
                            .map((b) {
                              final barberAppts = all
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
                                child: _BarberPerformanceCard(
                                  name: b.name,
                                  cuts: barberAppts,
                                  revenue: revenue,
                                  rating: b.rating,
                                  initials: b.initials,
                                ),
                              );
                            })
                            .toList(),
                      );
                    },
                    loading: () => _shimmer(height: 200),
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

  Widget _shimmer({required double height}) => Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        ),
      );
}

// ── KPI Card ──────────────────────────────────────────────────────────────────
class _KpiCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String trend;
  final bool positive;

  const _KpiCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.trend,
    required this.positive,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: (positive ? AppColors.success : AppColors.error)
                      .withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  trend,
                  style: AppTextStyles.caption.copyWith(
                    color: positive ? AppColors.success : AppColors.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(value,
              style: AppTextStyles.titleLarge
                  .copyWith(color: AppColors.textPrimary)),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}

// ── Bar Chart ─────────────────────────────────────────────────────────────────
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
                duration: 600.ms,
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
                      : Border.all(color: AppColors.border, width: 0.5),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                d['month'] as String,
                style: AppTextStyles.caption.copyWith(
                  color: isLast ? AppColors.primary : AppColors.textDisabled,
                  fontWeight: isLast ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

// ── Admin appointment row ─────────────────────────────────────────────────────
class _AdminAppointmentRow extends StatelessWidget {
  final AppointmentModel appointment;

  const _AdminAppointmentRow({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Text(
            AppFormatters.time(appointment.scheduledAt),
            style:
                AppTextStyles.labelMedium.copyWith(color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.clientName, style: AppTextStyles.titleSmall),
                Text(
                  '${appointment.barberName} · ${appointment.serviceName}',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          StatusBadge(status: appointment.status),
        ],
      ),
    );
  }
}

// ── Barber Performance Card ───────────────────────────────────────────────────
class _BarberPerformanceCard extends StatelessWidget {
  final String name;
  final int cuts;
  final double revenue;
  final double rating;
  final String initials;

  const _BarberPerformanceCard({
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
              gradient: AppColors.goldGradient,
              shape: BoxShape.circle,
            ),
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
                    Text('$cuts cortes',
                        style: AppTextStyles.caption),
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
