import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../data/datasources/mock/mock_data.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/app_card.dart';

class BarberProfileScreen extends ConsumerWidget {
  const BarberProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    final barber = MockData.barbers.firstWhere(
      (b) => b.userId == user?.id,
      orElse: () => MockData.barbers.first,
    );

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF141414), Color(0xFF0A0A0A)],
                ),
              ),
              child: Column(
                children: [
                  // Avatar + badge
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          gradient: AppColors.goldGradient,
                          shape: BoxShape.circle,
                          boxShadow: AppColors.goldGlow,
                        ),
                        child: Center(
                          child: Text(
                            barber.initials,
                            style: AppTextStyles.displayMedium.copyWith(
                              color: AppColors.onPrimary,
                              fontSize: 36,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          gradient: AppColors.goldGradient,
                          borderRadius: BorderRadius.circular(
                              AppConstants.radiusCircle),
                        ),
                        child: Text(
                          '★ ${barber.rating}',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.onPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ).animate().scale(
                    begin: const Offset(0.8, 0.8),
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),

                  const SizedBox(height: 16),
                  Text(barber.name, style: AppTextStyles.displaySmall)
                      .animate(delay: 100.ms)
                      .fadeIn(),

                  const SizedBox(height: 4),
                  Text(barber.specialty,
                          style: AppTextStyles.bodySmall
                              .copyWith(color: AppColors.primary))
                      .animate(delay: 150.ms)
                      .fadeIn(),

                  const SizedBox(height: 20),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatItem(
                          label: 'Cortes',
                          value: '${barber.totalCuts}'),
                      Container(
                          width: 1, height: 32, color: AppColors.divider),
                      _StatItem(
                          label: 'Avaliações',
                          value: '${barber.reviewCount}'),
                      Container(
                          width: 1, height: 32, color: AppColors.divider),
                      _StatItem(label: 'Nota', value: '${barber.rating}'),
                    ],
                  ).animate(delay: 200.ms).fadeIn(),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 16),

                // Bio
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.info_outline_rounded,
                              color: AppColors.primary, size: 16),
                          const SizedBox(width: 8),
                          Text('Sobre mim', style: AppTextStyles.titleSmall),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(barber.bio, style: AppTextStyles.bodyMedium),
                    ],
                  ),
                ).animate(delay: 250.ms).fadeIn(),

                const SizedBox(height: 16),

                // Working days
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.calendar_today_rounded,
                              color: AppColors.primary, size: 16),
                          const SizedBox(width: 8),
                          Text('Horários', style: AppTextStyles.titleSmall),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: barber.workingDays
                            .map((d) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceHighest,
                                    borderRadius: BorderRadius.circular(
                                        AppConstants.radiusCircle),
                                    border: Border.all(
                                        color: AppColors.border, width: 0.5),
                                  ),
                                  child: Text(d.substring(0, 3).toUpperCase(),
                                      style: AppTextStyles.labelSmall),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${barber.workingHoursStart} – ${barber.workingHoursEnd}',
                        style: AppTextStyles.bodySmall
                            .copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ).animate(delay: 300.ms).fadeIn(),

                const SizedBox(height: 28),

                Text('CONFIGURAÇÕES', style: AppTextStyles.goldLabel)
                    .animate(delay: 350.ms)
                    .fadeIn(),

                const SizedBox(height: 12),

                _OptionTile(
                  icon: Icons.person_outline_rounded,
                  label: 'Editar perfil',
                  onTap: () {},
                ).animate(delay: 375.ms).fadeIn(),

                _OptionTile(
                  icon: Icons.schedule_rounded,
                  label: 'Gerenciar horários',
                  onTap: () {},
                ).animate(delay: 400.ms).fadeIn(),

                _OptionTile(
                  icon: Icons.attach_money_rounded,
                  label: 'Meus ganhos',
                  onTap: () {},
                ).animate(delay: 425.ms).fadeIn(),

                const SizedBox(height: 28),

                AppButton.outlined(
                  label: 'Sair',
                  icon: Icons.logout_rounded,
                  onPressed: () async {
                    await ref.read(authNotifierProvider.notifier).logout();
                    if (context.mounted) context.go(AppRoutes.login);
                  },
                ).animate(delay: 450.ms).fadeIn(),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.titleLarge.copyWith(color: AppColors.primary)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _OptionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 4),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
          child: Icon(icon, color: AppColors.textSecondary, size: 18),
        ),
        title: Text(label, style: AppTextStyles.bodyLarge),
        trailing: const Icon(Icons.chevron_right_rounded,
            color: AppColors.textDisabled, size: 20),
        onTap: onTap,
      ),
    );
  }
}
