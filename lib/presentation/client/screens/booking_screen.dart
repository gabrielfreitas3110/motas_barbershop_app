import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/barber_provider.dart';
import '../../../domain/providers/service_provider.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/barber_avatar.dart';

class BookingScreen extends ConsumerWidget {
  const BookingScreen({super.key});

  static const _iconMap = {
    'cut': Icons.content_cut_rounded,
    'spa': Icons.spa_rounded,
    'face': Icons.face_rounded,
    'star': Icons.star_rounded,
    'brush': Icons.brush_rounded,
    'water_drop': Icons.water_drop_rounded,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingProvider);
    final services = ref.watch(activeServicesProvider);
    final barbers = ref.watch(availableBarbersProvider);

    final canProceed = booking.isComplete;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Agendar', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
        actions: [
          TextButton(
            onPressed: () => ref.read(bookingProvider.notifier).reset(),
            child: Text('Limpar',
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textDisabled)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Step 1: Service ─────────────────────────────────────────────
            _StepHeader(number: '01', title: 'Escolha o serviço'),
            const SizedBox(height: 12),

            services.when(
              data: (svcs) => Column(
                children: [
                  for (final svc in svcs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ServiceTile(
                        name: svc.name,
                        description: svc.description,
                        price: svc.price,
                        duration: svc.durationMinutes,
                        icon: _iconMap[svc.iconName] ??
                            Icons.spa_rounded,
                        isSelected: booking.selectedServiceId == svc.id,
                        onTap: () => ref
                            .read(bookingProvider.notifier)
                            .selectService(svc.id),
                      ),
                    ),
                ],
              ),
              loading: () => _shimmer(height: 200),
              error: (_, __) => const SizedBox(),
            ).animate(delay: 100.ms).fadeIn(),

            const SizedBox(height: 28),

            // ── Step 2: Barber ──────────────────────────────────────────────
            _StepHeader(number: '02', title: 'Escolha o barbeiro'),
            const SizedBox(height: 16),

            barbers.when(
              data: (brbs) => SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: brbs.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (_, i) {
                    final b = brbs[i];
                    return BarberAvatar(
                      barber: b,
                      size: 68,
                      showName: true,
                      showRating: true,
                      isSelected: booking.selectedBarberId == b.id,
                      onTap: () => ref
                          .read(bookingProvider.notifier)
                          .selectBarber(b.id),
                    );
                  },
                ),
              ),
              loading: () => _shimmer(height: 90),
              error: (_, __) => const SizedBox(),
            ).animate(delay: 200.ms).fadeIn(),

            const SizedBox(height: 28),

            // ── Step 3: Date ────────────────────────────────────────────────
            _StepHeader(number: '03', title: 'Escolha a data'),
            const SizedBox(height: 12),

            _DatePicker(
              selected: booking.selectedDate,
              onSelect: (d) =>
                  ref.read(bookingProvider.notifier).selectDate(d),
            ).animate(delay: 300.ms).fadeIn(),

            const SizedBox(height: 28),

            // ── Step 4: Time slot ───────────────────────────────────────────
            if (booking.selectedServiceId != null &&
                booking.selectedBarberId != null &&
                booking.selectedDate != null) ...[
              _StepHeader(number: '04', title: 'Escolha o horário'),
              const SizedBox(height: 12),
              ref.watch(serviceByIdProvider(booking.selectedServiceId!)).when(
                    loading: () => const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                    error: (_, __) => const SizedBox(),
                    data: (svc) => _SlotPicker(
                      selectedDate: booking.selectedDate!,
                      barberId: booking.selectedBarberId!,
                      serviceId: svc.id,
                      durationMinutes: svc.durationMinutes,
                      selectedSlot: booking.selectedSlot,
                      onSelect: (s) =>
                          ref.read(bookingProvider.notifier).selectSlot(s),
                    ),
                  )
                  .animate(delay: 400.ms)
                  .fadeIn(),
              const SizedBox(height: 28),
            ],

            // ── Confirm button ──────────────────────────────────────────────
            AppButton(
              label: 'Confirmar agendamento',
              icon: Icons.check_circle_outline_rounded,
              onPressed: canProceed
                  ? () => context.go(
                        '${AppRoutes.clientBook}/confirm',
                        extra: {
                          'serviceId': booking.selectedServiceId,
                          'barberId': booking.selectedBarberId,
                          'date': booking.selectedDate?.toIso8601String(),
                          'slot': booking.selectedSlot,
                        },
                      )
                  : null,
            ).animate(delay: 500.ms).fadeIn(),

            const SizedBox(height: 40),
          ],
        ),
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

// ── Step Header ───────────────────────────────────────────────────────────────
class _StepHeader extends StatelessWidget {
  final String number;
  final String title;
  const _StepHeader({required this.number, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            gradient: AppColors.goldGradient,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.onPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(title, style: AppTextStyles.titleSmall),
      ],
    );
  }
}

// ── Service Tile ──────────────────────────────────────────────────────────────
class _ServiceTile extends StatelessWidget {
  final String name;
  final String description;
  final double price;
  final int duration;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      hasGoldBorder: isSelected,
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : AppColors.surfaceHighest,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              border: isSelected
                  ? Border.all(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      width: 1)
                  : null,
            ),
            child: Icon(icon,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
                size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyles.titleSmall),
                Text(
                  '${AppFormatters.duration(duration)} · ${description.substring(0, description.length > 40 ? 40 : description.length)}...',
                  style: AppTextStyles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(AppFormatters.currency(price), style: AppTextStyles.priceSmall),
              if (isSelected)
                Icon(Icons.check_circle_rounded,
                    color: AppColors.primary, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Date Picker ───────────────────────────────────────────────────────────────
class _DatePicker extends StatelessWidget {
  final DateTime? selected;
  final ValueChanged<DateTime> onSelect;

  const _DatePicker({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final days = List.generate(
      14,
      (i) => DateTime(now.year, now.month, now.day + i),
    );

    return SizedBox(
      height: 84,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final day = days[i];
          final isSelected = selected != null &&
              day.year == selected!.year &&
              day.month == selected!.month &&
              day.day == selected!.day;
          final isToday = i == 0;

          return GestureDetector(
            onTap: () => onSelect(day),
            child: AnimatedContainer(
              duration: AppConstants.animFast,
              width: 54,
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.goldGradient : null,
                color: isSelected ? null : AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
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
                    AppFormatters.dayOfWeek(day).substring(0, 3).toUpperCase(),
                    style: AppTextStyles.caption.copyWith(
                      color: isSelected
                          ? AppColors.onPrimary
                          : AppColors.textDisabled,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    day.day.toString(),
                    style: AppTextStyles.titleMedium.copyWith(
                      color: isSelected ? AppColors.onPrimary : AppColors.textPrimary,
                      fontSize: 20,
                    ),
                  ),
                  if (isToday)
                    Container(
                      width: 4,
                      height: 4,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.onPrimary
                            : AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Slot Picker ───────────────────────────────────────────────────────────────
class _SlotPicker extends ConsumerWidget {
  final DateTime selectedDate;
  final String barberId;
  final String serviceId;
  final int durationMinutes;
  final String? selectedSlot;
  final ValueChanged<String> onSelect;

  const _SlotPicker({
    required this.selectedDate,
    required this.barberId,
    required this.serviceId,
    required this.durationMinutes,
    required this.selectedSlot,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final slots = ref.watch(
      availableSlotsProvider((
        barberId: barberId,
        date: selectedDate,
        durationMinutes: durationMinutes,
        serviceId: serviceId,
      )),
    );

    return slots.when(
      data: (available) => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: available
            .map(
              (s) => GestureDetector(
                onTap: () => onSelect(s),
                child: AnimatedContainer(
                  duration: AppConstants.animFast,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: selectedSlot == s
                        ? AppColors.goldGradient
                        : null,
                    color: selectedSlot == s ? null : AppColors.surfaceElevated,
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusMd),
                    border: Border.all(
                      color: selectedSlot == s
                          ? AppColors.primary
                          : AppColors.border,
                      width: selectedSlot == s ? 1.5 : 0.5,
                    ),
                  ),
                  child: Text(
                    s,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: selectedSlot == s
                          ? AppColors.onPrimary
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
      loading: () => const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.primary,
        ),
      ),
      error: (_, __) => const SizedBox(),
    );
  }
}
