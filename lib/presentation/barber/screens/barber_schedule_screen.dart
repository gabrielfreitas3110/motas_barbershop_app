import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/status_badge.dart';

class BarberScheduleScreen extends ConsumerStatefulWidget {
  const BarberScheduleScreen({super.key});

  @override
  ConsumerState<BarberScheduleScreen> createState() =>
      _BarberScheduleScreenState();
}

class _BarberScheduleScreenState extends ConsumerState<BarberScheduleScreen> {
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final allAppts = ref.watch(barberAppointmentsProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Agenda Completa', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
      ),
      body: Column(
        children: [
          // ── Week selector ───────────────────────────────────────────────
          Container(
            height: 88,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 14,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, i) {
                final now = DateTime.now();
                final day =
                    DateTime(now.year, now.month, now.day + i);
                final isSelected = _selectedDay.year == day.year &&
                    _selectedDay.month == day.month &&
                    _selectedDay.day == day.day;
                final isToday = i == 0;

                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = day),
                  child: AnimatedContainer(
                    duration: AppConstants.animFast,
                    width: 54,
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.goldGradient : null,
                      color: isSelected ? null : AppColors.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMd),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : isToday
                                ? AppColors.primary.withValues(alpha: 0.4)
                                : AppColors.border,
                        width: isSelected ? 1.5 : 0.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppFormatters.dayOfWeek(day)
                              .substring(0, 3)
                              .toUpperCase(),
                          style: AppTextStyles.caption.copyWith(
                            color: isSelected
                                ? AppColors.onPrimary
                                : AppColors.textDisabled,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          day.day.toString(),
                          style: AppTextStyles.titleMedium.copyWith(
                            color: isSelected
                                ? AppColors.onPrimary
                                : AppColors.textPrimary,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),
          const Divider(color: AppColors.divider, height: 1),

          // ── Day appointments ────────────────────────────────────────────
          Expanded(
            child: allAppts.when(
              data: (all) {
                final dayAppts = all
                    .where((a) =>
                        a.scheduledAt.year == _selectedDay.year &&
                        a.scheduledAt.month == _selectedDay.month &&
                        a.scheduledAt.day == _selectedDay.day)
                    .toList()
                  ..sort((a, b) =>
                      a.scheduledAt.compareTo(b.scheduledAt));

                if (dayAppts.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.event_busy_rounded,
                            color: AppColors.textDisabled, size: 48),
                        const SizedBox(height: 16),
                        Text('Sem agendamentos',
                            style: AppTextStyles.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          AppFormatters.fullDate(_selectedDay),
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: dayAppts.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) =>
                      _ScheduleCard(appointment: dayAppts[i])
                          .animate(delay: (i * 60).ms)
                          .fadeIn()
                          .slideX(begin: -0.05),
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: AppColors.primary),
              ),
              error: (_, __) => const SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final appointment;

  const _ScheduleCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      hasGoldBorder: appointment.status.isActive,
      child: Row(
        children: [
          // Time column
          Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  gradient: appointment.status.isActive
                      ? AppColors.goldGradient
                      : null,
                  color: appointment.status.isActive
                      ? null
                      : AppColors.surfaceHighest,
                  borderRadius:
                      BorderRadius.circular(AppConstants.radiusSm),
                ),
                child: Text(
                  AppFormatters.time(appointment.scheduledAt),
                  style: AppTextStyles.labelMedium.copyWith(
                    color: appointment.status.isActive
                        ? AppColors.onPrimary
                        : AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppFormatters.time(appointment.endsAt),
                style: AppTextStyles.caption,
              ),
            ],
          ),

          const SizedBox(width: 14),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.clientName,
                    style: AppTextStyles.titleSmall),
                const SizedBox(height: 3),
                Text(
                  '${appointment.serviceName} · ${AppFormatters.duration(appointment.serviceDurationMinutes)}',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 6),
                StatusBadge(status: appointment.status),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Price + actions
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                AppFormatters.currency(appointment.servicePrice),
                style: AppTextStyles.priceSmall,
              ),
              if (appointment.status.isActive) ...[
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceHighest,
                      borderRadius: BorderRadius.circular(
                          AppConstants.radiusCircle),
                      border: Border.all(
                          color: AppColors.border, width: 0.5),
                    ),
                    child: Text(
                      'Detalhes',
                      style: AppTextStyles.caption.copyWith(
                          color: AppColors.primary),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
