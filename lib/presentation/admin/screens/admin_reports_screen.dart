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
import '../../common/widgets/app_card.dart';

class AdminReportsScreen extends ConsumerWidget {
  const AdminReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allAppts = ref.watch(allAppointmentsProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Relatórios', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.download_rounded, color: AppColors.primary),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Period summary ────────────────────────────────────────────
            Text('RESUMO DO PERÍODO', style: AppTextStyles.goldLabel)
                .animate()
                .fadeIn(),
            const SizedBox(height: 12),

            allAppts.when(
              data: (all) {
                final completed = all
                    .where((a) => a.status == AppointmentStatus.completed)
                    .toList();
                final totalRevenue =
                    completed.fold<double>(0, (s, a) => s + a.servicePrice);
                final cancelled = all
                    .where((a) => a.status == AppointmentStatus.cancelled)
                    .length;
                final scheduled = all
                    .where((a) => a.status.isActive)
                    .length;

                return Column(
                  children: [
                    AppGoldCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Faturamento Total',
                                  style: AppTextStyles.titleSmall),
                              Text(
                                AppFormatters.currency(totalRevenue),
                                style: AppTextStyles.price,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Divider(
                              color: AppColors.divider, thickness: 0.5),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _ReportStat(
                                  label: 'Concluídos',
                                  value: '${completed.length}',
                                  color: AppColors.success),
                              _ReportStat(
                                  label: 'Agendados',
                                  value: '$scheduled',
                                  color: AppColors.primary),
                              _ReportStat(
                                  label: 'Cancelados',
                                  value: '$cancelled',
                                  color: AppColors.error),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
              loading: () => _shimmer(120),
              error: (_, __) => const SizedBox(),
            ).animate(delay: 100.ms).fadeIn(),

            const SizedBox(height: 28),

            // ── Monthly revenue ───────────────────────────────────────────
            Text('FATURAMENTO MENSAL', style: AppTextStyles.goldLabel)
                .animate(delay: 150.ms)
                .fadeIn(),
            const SizedBox(height: 12),

            AppCard(
              child: Column(
                children: [
                  for (final entry in MockData.monthlyRevenue)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 40,
                            child: Text(
                              entry['month'] as String,
                              style: AppTextStyles.labelMedium,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Stack(
                              children: [
                                Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceHighest,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                FractionallySizedBox(
                                  widthFactor: (entry['value'] as double) /
                                      12000,
                                  child: Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      gradient: AppColors.goldGradient,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 70,
                            child: Text(
                              AppFormatters.currency(
                                  entry['value'] as double),
                              style: AppTextStyles.labelMedium.copyWith(
                                  color: AppColors.primary),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ).animate(delay: 200.ms).fadeIn(),

            const SizedBox(height: 28),

            // ── Services ranking ──────────────────────────────────────────
            Text('SERVIÇOS MAIS VENDIDOS', style: AppTextStyles.goldLabel)
                .animate(delay: 300.ms)
                .fadeIn(),
            const SizedBox(height: 12),

            allAppts.when(
              data: (all) {
                // Count by service
                final Map<String, int> counts = {};
                final Map<String, double> revenues = {};
                for (final a in all.where(
                    (a) => a.status == AppointmentStatus.completed)) {
                  counts[a.serviceName] = (counts[a.serviceName] ?? 0) + 1;
                  revenues[a.serviceName] =
                      (revenues[a.serviceName] ?? 0) + a.servicePrice;
                }
                final sorted = counts.entries.toList()
                  ..sort((a, b) => b.value.compareTo(a.value));

                return Column(
                  children: [
                    for (int i = 0; i < sorted.length; i++) ...[
                      _ServiceRankRow(
                        rank: i + 1,
                        name: sorted[i].key,
                        count: sorted[i].value,
                        revenue: revenues[sorted[i].key] ?? 0,
                      ).animate(delay: (i * 60 + 350).ms).fadeIn(),
                      if (i < sorted.length - 1)
                        const Divider(
                            color: AppColors.divider, thickness: 0.5),
                    ],
                  ],
                );
              },
              loading: () => _shimmer(200),
              error: (_, __) => const SizedBox(),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _shimmer(double h) => Container(
        height: h,
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        ),
      );
}

class _ReportStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ReportStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.titleLarge.copyWith(color: color)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _ServiceRankRow extends StatelessWidget {
  final int rank;
  final String name;
  final int count;
  final double revenue;

  const _ServiceRankRow({
    required this.rank,
    required this.name,
    required this.count,
    required this.revenue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '#$rank',
              style: AppTextStyles.labelMedium.copyWith(
                color: rank == 1 ? AppColors.primary : AppColors.textDisabled,
              ),
            ),
          ),
          Expanded(child: Text(name, style: AppTextStyles.titleSmall)),
          Text('$count ×', style: AppTextStyles.bodySmall),
          const SizedBox(width: 16),
          Text(AppFormatters.currency(revenue),
              style: AppTextStyles.priceSmall),
        ],
      ),
    );
  }
}
