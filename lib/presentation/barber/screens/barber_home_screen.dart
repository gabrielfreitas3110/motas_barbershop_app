import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/models/appointment_model.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/app_logo.dart';
import '../../common/widgets/status_badge.dart';

class BarberHomeScreen extends ConsumerWidget {
  const BarberHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final todayAppts = ref.watch(todayBarberAppointmentsProvider);
    final allAppts = ref.watch(barberAppointmentsProvider);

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
                    'Olá, ${user?.firstName ?? 'barbeiro'} ✂️',
                    style: AppTextStyles.displaySmall,
                  ).animate().fadeIn(duration: 400.ms),

                  const SizedBox(height: 4),
                  Text(
                    AppFormatters.fullDate(DateTime.now()),
                    style: AppTextStyles.bodyMedium,
                  ).animate(delay: 100.ms).fadeIn(),

                  const SizedBox(height: 24),

                  // ── Today stats ──────────────────────────────────────────
                  todayAppts.when(
                    data: (list) => _TodayStats(appointments: list)
                        .animate(delay: 150.ms)
                        .fadeIn()
                        .slideY(begin: 0.1),
                    loading: () => _shimmer(height: 100),
                    error: (_, __) => const SizedBox(),
                  ),

                  const SizedBox(height: 28),

                  // ── Today's agenda ────────────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('AGENDA DE HOJE', style: AppTextStyles.goldLabel),
                      allAppts.when(
                        data: (all) {
                          final todayCount = all
                              .where((a) => a.isToday)
                              .length;
                          return Text(
                            '$todayCount agendamentos',
                            style: AppTextStyles.caption,
                          );
                        },
                        loading: () => const SizedBox(),
                        error: (_, __) => const SizedBox(),
                      ),
                    ],
                  ).animate(delay: 200.ms).fadeIn(),

                  const SizedBox(height: 12),

                  todayAppts.when(
                    data: (list) => list.isEmpty
                        ? _EmptyDay()
                        : Column(
                            children: [
                              for (int i = 0; i < list.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: _AgendaCard(appointment: list[i])
                                      .animate(delay: (i * 80 + 250).ms)
                                      .fadeIn()
                                      .slideX(begin: -0.05),
                                ),
                            ],
                          ),
                    loading: () => _shimmer(height: 200),
                    error: (_, __) => const SizedBox(),
                  ),

                  const SizedBox(height: 28),

                  // ── Upcoming ──────────────────────────────────────────────
                  Text('PRÓXIMOS DIAS', style: AppTextStyles.goldLabel)
                      .animate(delay: 500.ms)
                      .fadeIn(),

                  const SizedBox(height: 12),

                  allAppts.when(
                    data: (all) {
                      final upcoming = all
                          .where((a) => a.isUpcoming && !a.isToday)
                          .take(4)
                          .toList();
                      return Column(
                        children: [
                          for (int i = 0; i < upcoming.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _CompactAppointmentCard(
                                      appointment: upcoming[i])
                                  .animate(delay: (i * 60 + 550).ms)
                                  .fadeIn(),
                            ),
                        ],
                      );
                    },
                    loading: () => _shimmer(height: 120),
                    error: (_, __) => const SizedBox(),
                  ),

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

// ── Today Stats ───────────────────────────────────────────────────────────────
class _TodayStats extends StatelessWidget {
  final List<AppointmentModel> appointments;

  const _TodayStats({required this.appointments});

  @override
  Widget build(BuildContext context) {
    final total = appointments.length;
    final completed =
        appointments.where((a) => a.status == AppointmentStatus.completed).length;
    final revenue = appointments
        .where((a) => a.status == AppointmentStatus.completed)
        .fold<double>(0, (sum, a) => sum + a.servicePrice);

    return AppGoldCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatBox(
            icon: Icons.calendar_today_rounded,
            label: 'Total hoje',
            value: '$total',
          ),
          Container(width: 1, height: 40, color: AppColors.divider),
          _StatBox(
            icon: Icons.check_circle_outline_rounded,
            label: 'Concluídos',
            value: '$completed',
          ),
          Container(width: 1, height: 40, color: AppColors.divider),
          _StatBox(
            icon: Icons.attach_money_rounded,
            label: 'Recebido',
            value: AppFormatters.currency(revenue),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatBox({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(height: 6),
        Text(value,
            style: AppTextStyles.titleMedium
                .copyWith(color: AppColors.textPrimary)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

// ── Agenda Card ───────────────────────────────────────────────────────────────
class _AgendaCard extends StatelessWidget {
  final AppointmentModel appointment;

  const _AgendaCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      hasGoldBorder: appointment.status == AppointmentStatus.confirmed ||
          appointment.status == AppointmentStatus.inProgress,
      child: Row(
        children: [
          // Time
          SizedBox(
            width: 52,
            child: Column(
              children: [
                Text(
                  AppFormatters.time(appointment.scheduledAt),
                  style: AppTextStyles.titleSmall
                      .copyWith(color: AppColors.primary),
                ),
                Text(
                  AppFormatters.time(appointment.endsAt),
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),

          Container(
            width: 1,
            height: 40,
            color: AppColors.border,
            margin: const EdgeInsets.symmetric(horizontal: 12),
          ),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.clientName, style: AppTextStyles.titleSmall),
                const SizedBox(height: 2),
                Text(
                  '${appointment.serviceName} · ${AppFormatters.duration(appointment.serviceDurationMinutes)}',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                AppFormatters.currency(appointment.servicePrice),
                style: AppTextStyles.priceSmall,
              ),
              const SizedBox(height: 4),
              StatusBadge(status: appointment.status),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Compact card ──────────────────────────────────────────────────────────────
class _CompactAppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;

  const _CompactAppointmentCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.surfaceHighest,
              borderRadius: BorderRadius.circular(AppConstants.radiusSm),
            ),
            child: Center(
              child: Text(
                appointment.scheduledAt.day.toString(),
                style: AppTextStyles.titleSmall
                    .copyWith(color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.clientName, style: AppTextStyles.titleSmall),
                Text(
                  '${AppFormatters.relativeDate(appointment.scheduledAt)} · ${AppFormatters.time(appointment.scheduledAt)} · ${appointment.serviceName}',
                  style: AppTextStyles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text(
            AppFormatters.currency(appointment.servicePrice),
            style: AppTextStyles.priceSmall,
          ),
        ],
      ),
    );
  }
}

// ── Empty day ─────────────────────────────────────────────────────────────────
class _EmptyDay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              const Icon(Icons.event_available_rounded,
                  color: AppColors.textDisabled, size: 32),
              const SizedBox(height: 8),
              Text('Nenhum agendamento hoje', style: AppTextStyles.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
