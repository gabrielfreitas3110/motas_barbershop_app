import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/models/appointment_model.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/status_badge.dart';

class ClientAppointmentsScreen extends ConsumerStatefulWidget {
  const ClientAppointmentsScreen({super.key});

  @override
  ConsumerState<ClientAppointmentsScreen> createState() =>
      _ClientAppointmentsScreenState();
}

class _ClientAppointmentsScreenState
    extends ConsumerState<ClientAppointmentsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Agendamentos', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: TabBar(
              controller: _tabCtrl,
              indicator: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelStyle: AppTextStyles.labelMedium
                  .copyWith(color: AppColors.onPrimary),
              unselectedLabelStyle: AppTextStyles.labelMedium,
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: 'Próximos'),
                Tab(text: 'Histórico'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _AppointmentList(
            provider: upcomingClientAppointmentsProvider,
            emptyMessage: 'Nenhum agendamento próximo',
            emptySubtitle: 'Que tal agendar um horário agora?',
            showBookButton: true,
          ),
          _AppointmentList(
            provider: pastClientAppointmentsProvider,
            emptyMessage: 'Nenhum histórico',
            emptySubtitle: 'Seus agendamentos concluídos\naparecerão aqui.',
            showBookButton: false,
          ),
        ],
      ),
    );
  }
}

class _AppointmentList extends ConsumerWidget {
  final ProviderListenable<AsyncValue<List<AppointmentModel>>> provider;
  final String emptyMessage;
  final String emptySubtitle;
  final bool showBookButton;

  const _AppointmentList({
    required this.provider,
    required this.emptyMessage,
    required this.emptySubtitle,
    required this.showBookButton,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appts = ref.watch(provider);

    return appts.when(
      data: (list) {
        if (list.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.calendar_today_outlined,
                        color: AppColors.textDisabled, size: 36),
                  ),
                  const SizedBox(height: 20),
                  Text(emptyMessage, style: AppTextStyles.titleMedium),
                  const SizedBox(height: 8),
                  Text(
                    emptySubtitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium,
                  ),
                  if (showBookButton) ...[
                    const SizedBox(height: 24),
                    AppButton(
                      label: 'Agendar agora',
                      width: 180,
                      onPressed: () => context.go(AppRoutes.clientBook),
                    ),
                  ],
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) =>
              _AppointmentCard(appointment: list[i])
                  .animate(delay: (i * 60).ms)
                  .fadeIn()
                  .slideY(begin: 0.1),
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primary,
        ),
      ),
      error: (e, _) => Center(child: Text('Erro: $e')),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;

  const _AppointmentCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      hasGoldBorder: appointment.status == AppointmentStatus.confirmed,
      child: Column(
        children: [
          Row(
            children: [
              // Date block
              Container(
                width: 48,
                height: 56,
                decoration: BoxDecoration(
                  gradient: appointment.status.isActive
                      ? AppColors.goldGradient
                      : null,
                  color: appointment.status.isActive
                      ? null
                      : AppColors.surfaceHighest,
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appointment.scheduledAt.day.toString().padLeft(2, '0'),
                      style: AppTextStyles.titleMedium.copyWith(
                        color: appointment.status.isActive
                            ? AppColors.onPrimary
                            : AppColors.textSecondary,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      AppFormatters.monthYear(appointment.scheduledAt)
                          .substring(0, 3)
                          .toUpperCase(),
                      style: AppTextStyles.caption.copyWith(
                        color: appointment.status.isActive
                            ? AppColors.onPrimary
                            : AppColors.textDisabled,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(appointment.serviceName,
                        style: AppTextStyles.titleSmall),
                    const SizedBox(height: 3),
                    Text(
                      '${appointment.barberName} · ${AppFormatters.time(appointment.scheduledAt)}',
                      style: AppTextStyles.bodySmall,
                    ),
                    const SizedBox(height: 6),
                    StatusBadge(status: appointment.status),
                  ],
                ),
              ),

              // Price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    AppFormatters.currency(appointment.servicePrice),
                    style: AppTextStyles.priceSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppFormatters.relativeDate(appointment.scheduledAt),
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ],
          ),

          // Cancel button for active upcoming
          if (appointment.status.isActive && appointment.isUpcoming) ...[
            const SizedBox(height: 12),
            const Divider(color: AppColors.divider, thickness: 0.5),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.cancel_outlined,
                        size: 15, color: AppColors.error),
                    label: Text(
                      'Cancelar',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.error),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share_outlined,
                        size: 15, color: AppColors.primary),
                    label: Text(
                      'Compartilhar',
                      style: AppTextStyles.bodySmall
                          .copyWith(color: AppColors.primary),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
