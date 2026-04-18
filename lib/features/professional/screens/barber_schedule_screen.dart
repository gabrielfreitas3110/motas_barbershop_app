import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/status_badge.dart';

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
          SizedBox(
            height: 88,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenHorizontalPadding),
              scrollDirection: Axis.horizontal,
              itemCount: 14,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: 10),
              itemBuilder: (_, i) {
                final now = DateTime.now();
                final day = DateTime(now.year, now.month, now.day + i);
                final isSel = _selectedDay.year == day.year &&
                    _selectedDay.month == day.month &&
                    _selectedDay.day == day.day;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = day),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 54,
                    decoration: BoxDecoration(
                      gradient: isSel ? AppColors.goldGradient : null,
                      color: isSel ? null : AppColors.surfaceElevated,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMd),
                      border: Border.all(
                        color: isSel
                            ? AppColors.primary
                            : i == 0
                                ? AppColors.primary.withValues(alpha: 0.4)
                                : AppColors.border,
                        width: isSel ? 1.5 : 0.5,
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
                            color: isSel
                                ? AppColors.onPrimary
                                : AppColors.textDisabled,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          day.day.toString(),
                          style: AppTextStyles.titleMedium.copyWith(
                            color: isSel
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

          const Divider(color: AppColors.divider, height: 1),

          Expanded(
            child: allAppts.when(
              data: (all) {
                final dayAppts = all
                    .where((a) =>
                        a.scheduledAt.year == _selectedDay.year &&
                        a.scheduledAt.month == _selectedDay.month &&
                        a.scheduledAt.day == _selectedDay.day)
                    .toList()
                  ..sort(
                      (a, b) => a.scheduledAt.compareTo(b.scheduledAt));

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
                        Text(AppFormatters.fullDate(_selectedDay),
                            style: AppTextStyles.bodySmall),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(
                      AppDimensions.screenHorizontalPadding),
                  itemCount: dayAppts.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: 10),
                  itemBuilder: (_, i) => _ScheduleCard(
                          appointment: dayAppts[i])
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
          Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  gradient: appointment.status.isActive
                      ? AppColors.goldGradient
                      : null,
                  color: appointment.status.isActive
                      ? null
                      : AppColors.surfaceHighest,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusSm),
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
              Text(AppFormatters.time(appointment.endsAt),
                  style: AppTextStyles.caption),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.clientName,
                    style: AppTextStyles.titleSmall),
                const SizedBox(height: 3),
                Text(
                    '${appointment.serviceName} · ${AppFormatters.duration(appointment.serviceDurationMinutes)}',
                    style: AppTextStyles.bodySmall),
                const SizedBox(height: 6),
                StatusBadge(status: appointment.status),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(AppFormatters.currency(appointment.servicePrice),
              style: AppTextStyles.priceSmall),
        ],
      ),
    );
  }
}
