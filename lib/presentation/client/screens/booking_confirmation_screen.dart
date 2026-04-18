import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/mocks/mock_data.dart';
import '../../../domain/models/appointment_line_model.dart';
import '../../../domain/models/appointment_model.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/app_card.dart';

class BookingConfirmationScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> bookingData;

  const BookingConfirmationScreen({super.key, required this.bookingData});

  @override
  ConsumerState<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState
    extends ConsumerState<BookingConfirmationScreen> {
  bool _isConfirming = false;
  bool _isConfirmed = false;

  String get _serviceId => widget.bookingData['serviceId'] as String? ?? '';
  String get _barberId => widget.bookingData['barberId'] as String? ?? '';
  String get _slot => widget.bookingData['slot'] as String? ?? '';
  DateTime? get _date {
    final s = widget.bookingData['date'] as String?;
    return s != null ? DateTime.parse(s) : null;
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    final service = MockData.services.firstWhere(
      (s) => s.id == _serviceId,
      orElse: () => MockData.services.first,
    );
    final barber = MockData.barbers.firstWhere(
      (b) => b.id == _barberId,
      orElse: () => MockData.barbers.first,
    );

    DateTime? scheduledAt;
    if (_date != null && _slot.isNotEmpty) {
      final parts = _slot.split(':');
      scheduledAt = DateTime(
        _date!.year,
        _date!.month,
        _date!.day,
        int.parse(parts[0]),
        int.parse(parts[1]),
      );
    }

    if (_isConfirmed) {
      return _SuccessView(serviceName: service.name);
    }

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Confirmar', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    // ── Summary card ───────────────────────────────────────
                    AppGoldCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // Header
                          Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  gradient: AppColors.goldGradient,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.content_cut_rounded,
                                    color: AppColors.onPrimary, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(service.name,
                                        style: AppTextStyles.titleMedium),
                                    Text(
                                      AppFormatters.duration(
                                          service.durationMinutes),
                                      style: AppTextStyles.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                AppFormatters.currency(service.price),
                                style: AppTextStyles.price,
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),
                          const Divider(
                              color: AppColors.divider, thickness: 0.5),
                          const SizedBox(height: 16),

                          // Details
                          _DetailRow(
                            icon: Icons.person_rounded,
                            label: 'Barbeiro',
                            value: barber.name,
                          ),
                          const SizedBox(height: 12),
                          if (scheduledAt != null) ...[
                            _DetailRow(
                              icon: Icons.calendar_today_rounded,
                              label: 'Data',
                              value: AppFormatters.fullDate(scheduledAt),
                            ),
                            const SizedBox(height: 12),
                            _DetailRow(
                              icon: Icons.access_time_rounded,
                              label: 'Horário',
                              value:
                                  '${AppFormatters.time(scheduledAt)} – ${AppFormatters.time(scheduledAt.add(Duration(minutes: service.durationMinutes)))}',
                            ),
                            const SizedBox(height: 12),
                          ],
                          _DetailRow(
                            icon: Icons.person_outline_rounded,
                            label: 'Cliente',
                            value: user?.name ?? 'Você',
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),

                    const SizedBox(height: 20),

                    // ── Policy note ────────────────────────────────────────
                    AppCard(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.info_outline_rounded,
                              color: AppColors.primary, size: 16),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Cancelamentos com menos de 2h de antecedência podem resultar em cobrança de taxa.',
                              style: AppTextStyles.caption,
                            ),
                          ),
                        ],
                      ),
                    ).animate(delay: 200.ms).fadeIn(),
                  ],
                ),
              ),
            ),

            // ── Actions ────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  AppButton(
                    label: 'Confirmar agendamento',
                    isLoading: _isConfirming,
                    onPressed: _confirm,
                  ),
                  const SizedBox(height: 12),
                  AppButton.outlined(
                    label: 'Voltar e editar',
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
            ).animate(delay: 300.ms).fadeIn(),
          ],
        ),
      ),
    );
  }

  Future<void> _confirm() async {
    setState(() => _isConfirming = true);

    final user = ref.read(currentUserProvider);
    final service = MockData.services.firstWhere((s) => s.id == _serviceId);
    final barber = MockData.barbers.firstWhere((b) => b.id == _barberId);

    final parts = _slot.split(':');
    final scheduledAt = DateTime(
      _date!.year,
      _date!.month,
      _date!.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );

    try {
      await ref.read(appointmentRepositoryProvider).createBookingFromDrafts(
            clientId: user?.id ?? '',
            clientName: user?.name ?? '',
            scheduledAt: scheduledAt,
            drafts: [
              AppointmentLineDraft(
                serviceId: service.id,
                barberId: barber.id,
              ),
            ],
          );

      ref.read(bookingProvider.notifier).reset();

      if (mounted) setState(() => _isConfirmed = true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _isConfirming = false);
    }
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 16),
        const SizedBox(width: 10),
        Text('$label:', style: AppTextStyles.bodySmall),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.titleSmall.copyWith(fontSize: 13),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

// ── Success view ──────────────────────────────────────────────────────────────
class _SuccessView extends StatelessWidget {
  final String serviceName;

  const _SuccessView({required this.serviceName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.success.withValues(alpha: 0.12),
                    border: Border.all(
                      color: AppColors.success.withValues(alpha: 0.5),
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: AppColors.success, size: 48),
                )
                    .animate()
                    .scale(
                      begin: const Offset(0.5, 0.5),
                      end: const Offset(1, 1),
                      duration: 500.ms,
                      curve: Curves.easeOutBack,
                    )
                    .fadeIn(),
                const SizedBox(height: 32),
                Text('Agendado!', style: AppTextStyles.displayMedium)
                    .animate(delay: 200.ms)
                    .fadeIn()
                    .slideY(begin: 0.2),
                const SizedBox(height: 8),
                Text(
                  'Seu $serviceName foi agendado com sucesso.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium,
                ).animate(delay: 300.ms).fadeIn(),
                const SizedBox(height: 48),
                AppButton(
                  label: 'Ver meus agendamentos',
                  onPressed: () => context.go(AppRoutes.clientAppointments),
                ).animate(delay: 400.ms).fadeIn(),
                const SizedBox(height: 12),
                AppButton.outlined(
                  label: 'Voltar ao início',
                  onPressed: () => context.go(AppRoutes.clientHome),
                ).animate(delay: 500.ms).fadeIn(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
