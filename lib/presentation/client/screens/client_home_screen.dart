import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/datasources/mock/mock_data.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../../domain/providers/barber_provider.dart';
import '../../../domain/providers/service_provider.dart';
import '../../common/widgets/app_card.dart';
import '../../common/widgets/app_logo.dart';
import '../../common/widgets/barber_avatar.dart';
import '../../common/widgets/status_badge.dart';

class ClientHomeScreen extends ConsumerWidget {
  const ClientHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final nextAppt = ref.watch(nextAppointmentProvider);
    final services = ref.watch(activeServicesProvider);
    final barbers = ref.watch(availableBarbersProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ──────────────────────────────────────────────────────
          SliverAppBar(
            backgroundColor: AppColors.scaffold,
            floating: true,
            pinned: false,
            expandedHeight: 0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: const AppLogo(size: 36),
            ),
            leadingWidth: 56,
            actions: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_none_rounded,
                        color: AppColors.textPrimary, size: 26),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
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

                  // ── Greeting ────────────────────────────────────────────
                  Text(
                    'Olá, ${user?.firstName ?? 'bem-vindo'} 👋',
                    style: AppTextStyles.displaySmall,
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),

                  const SizedBox(height: 4),

                  Text(
                    AppFormatters.fullDate(DateTime.now()),
                    style: AppTextStyles.bodyMedium,
                  ).animate(delay: 100.ms).fadeIn(),

                  const SizedBox(height: 28),

                  // ── Promo banner ────────────────────────────────────────
                  _PromoBanner()
                      .animate(delay: 150.ms)
                      .fadeIn()
                      .slideY(begin: 0.1),

                  const SizedBox(height: 28),

                  // ── Next appointment ────────────────────────────────────
                  Text(
                    'PRÓXIMO AGENDAMENTO',
                    style: AppTextStyles.goldLabel,
                  ).animate(delay: 200.ms).fadeIn(),

                  const SizedBox(height: 12),

                  nextAppt.when(
                    data: (appt) => appt != null
                        ? _NextAppointmentCard(appointment: appt)
                        : _NoAppointmentCard()
                              .animate(delay: 250.ms)
                              .fadeIn(),
                    loading: () => _shimmerBox(height: 120),
                    error: (_, __) => const SizedBox(),
                  ).animate(delay: 250.ms).fadeIn(),

                  const SizedBox(height: 28),

                  // ── Services ────────────────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('SERVIÇOS', style: AppTextStyles.goldLabel),
                      TextButton(
                        onPressed: () => context.go(AppRoutes.clientBook),
                        child: Text('Ver todos',
                            style: AppTextStyles.bodySmall
                                .copyWith(color: AppColors.primary)),
                      ),
                    ],
                  ).animate(delay: 300.ms).fadeIn(),

                  const SizedBox(height: 12),

                  services.when(
                    data: (svcs) => GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.65,
                      ),
                      itemCount: svcs.length,
                      itemBuilder: (_, i) => _ServiceCard(service: svcs[i], index: i),
                    ),
                    loading: () => _shimmerBox(height: 200),
                    error: (_, __) => const SizedBox(),
                  ).animate(delay: 350.ms).fadeIn(),

                  const SizedBox(height: 28),

                  // ── Barbers ──────────────────────────────────────────────
                  Text('NOSSOS BARBEIROS', style: AppTextStyles.goldLabel)
                      .animate(delay: 400.ms)
                      .fadeIn(),

                  const SizedBox(height: 16),

                  barbers.when(
                    data: (brbs) => SizedBox(
                      height: 108,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: brbs.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 20),
                        itemBuilder: (_, i) => BarberAvatar(
                          barber: brbs[i],
                          size: 64,
                          showName: true,
                          showRating: true,
                          onTap: () {},
                        ),
                      ),
                    ),
                    loading: () => _shimmerBox(height: 80),
                    error: (_, __) => const SizedBox(),
                  ).animate(delay: 450.ms).fadeIn(),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _shimmerBox({required double height}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
    );
  }
}

// ── Promo Banner ────────────────────────────────────────────────────────────
class _PromoBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final promo = MockData.promotions.first;
    return AppGoldCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    promo['tag'] as String,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(promo['title'] as String, style: AppTextStyles.titleLarge),
                const SizedBox(height: 2),
                Text(promo['subtitle'] as String,
                    style: AppTextStyles.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'R\$ ${(promo['originalPrice'] as double).toStringAsFixed(0)}',
                      style: AppTextStyles.caption.copyWith(
                        decoration: TextDecoration.lineThrough,
                        color: AppColors.textDisabled,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'R\$ ${(promo['promoPrice'] as double).toStringAsFixed(0)}',
                      style: AppTextStyles.price,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.15),
              border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.4), width: 1),
            ),
            child: const Icon(Icons.local_offer_rounded,
                color: AppColors.primary, size: 28),
          ),
        ],
      ),
    );
  }
}

// ── Next Appointment Card ────────────────────────────────────────────────────
class _NextAppointmentCard extends StatelessWidget {
  final appointment;

  const _NextAppointmentCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      hasGoldBorder: true,
      child: Row(
        children: [
          // Date block
          Container(
            width: 56,
            height: 64,
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  appointment.scheduledAt.day.toString().padLeft(2, '0'),
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.onPrimary,
                    fontSize: 22,
                  ),
                ),
                Text(
                  AppFormatters.monthYear(appointment.scheduledAt)
                      .substring(0, 3)
                      .toUpperCase(),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appointment.serviceName,
                    style: AppTextStyles.titleSmall),
                const SizedBox(height: 4),
                Text(
                  '${appointment.barberName} · ${AppFormatters.time(appointment.scheduledAt)}',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    StatusBadge(status: appointment.status),
                    const SizedBox(width: 8),
                    Text(
                      AppFormatters.relativeDate(appointment.scheduledAt),
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Text(
            AppFormatters.currency(appointment.servicePrice),
            style: AppTextStyles.priceSmall,
          ),
        ],
      ),
    );
  }
}

// ── No Appointment Placeholder ───────────────────────────────────────────────
class _NoAppointmentCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surfaceHighest,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: Icon(Icons.calendar_today_outlined,
                color: AppColors.textDisabled, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nenhum agendamento', style: AppTextStyles.titleSmall),
                const SizedBox(height: 2),
                Text('Que tal agendar agora?', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          TextButton(
            onPressed: () => context.go(AppRoutes.clientBook),
            child: Text('Agendar',
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

// ── Service Card ─────────────────────────────────────────────────────────────
class _ServiceCard extends StatelessWidget {
  final dynamic service;
  final int index;

  const _ServiceCard({required this.service, required this.index});

  static const _iconMap = {
    'cut': Icons.content_cut_rounded,
    'spa': Icons.spa_rounded,
    'face': Icons.face_rounded,
    'star': Icons.star_rounded,
    'brush': Icons.brush_rounded,
    'water_drop': Icons.water_drop_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.go(AppRoutes.clientBook),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            _iconMap[service.iconName] ?? Icons.spa_rounded,
            color: AppColors.primary,
            size: 22,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(service.name,
                  style: AppTextStyles.titleSmall, maxLines: 1),
              const SizedBox(height: 2),
              Text(
                AppFormatters.currency(service.price),
                style: AppTextStyles.priceSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
