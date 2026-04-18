import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../domain/providers/appointment_provider.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/app_card.dart';

class ClientProfileScreen extends ConsumerWidget {
  const ClientProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final appointments = ref.watch(clientAppointmentsProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: CustomScrollView(
        slivers: [
          // ── Header ───────────────────────────────────────────────────────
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
                  // Avatar
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      gradient: AppColors.goldGradient,
                      shape: BoxShape.circle,
                      boxShadow: AppColors.goldGlow,
                    ),
                    child: Center(
                      child: Text(
                        user?.initials ?? '?',
                        style: AppTextStyles.displaySmall.copyWith(
                          color: AppColors.onPrimary,
                          fontSize: 32,
                        ),
                      ),
                    ),
                  ).animate().scale(
                    begin: const Offset(0.8, 0.8),
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),

                  const SizedBox(height: 16),
                  Text(
                    user?.name ?? '',
                    style: AppTextStyles.displaySmall,
                  ).animate(delay: 100.ms).fadeIn(),

                  const SizedBox(height: 4),
                  Text(
                    user?.email ?? '',
                    style: AppTextStyles.bodyMedium,
                  ).animate(delay: 150.ms).fadeIn(),

                  const SizedBox(height: 4),
                  Text(
                    user?.phone ?? '',
                    style: AppTextStyles.bodySmall,
                  ).animate(delay: 200.ms).fadeIn(),

                  const SizedBox(height: 20),

                  // Stats row
                  appointments.when(
                    data: (all) {
                      final completed = all
                          .where((a) =>
                              a.status.name == 'completed')
                          .length;
                      final total = all.length;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _StatItem(label: 'Visitas', value: '$total'),
                          Container(
                              width: 1, height: 32, color: AppColors.divider),
                          _StatItem(
                              label: 'Concluídos', value: '$completed'),
                          Container(
                              width: 1, height: 32, color: AppColors.divider),
                          _StatItem(label: 'Pendentes', value: '${total - completed}'),
                        ],
                      );
                    },
                    loading: () => const SizedBox(height: 32),
                    error: (_, __) => const SizedBox(),
                  ).animate(delay: 250.ms).fadeIn(),
                ],
              ),
            ),
          ),

          // ── Options ───────────────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 16),

                Text('MINHA CONTA', style: AppTextStyles.goldLabel)
                    .animate(delay: 300.ms)
                    .fadeIn(),

                const SizedBox(height: 12),

                _OptionTile(
                  icon: Icons.person_outline_rounded,
                  label: 'Editar perfil',
                  onTap: () {},
                ).animate(delay: 350.ms).fadeIn(),

                _OptionTile(
                  icon: Icons.lock_outline_rounded,
                  label: 'Alterar senha',
                  onTap: () {},
                ).animate(delay: 375.ms).fadeIn(),

                _OptionTile(
                  icon: Icons.notifications_none_rounded,
                  label: 'Notificações',
                  trailing: _badge('2'),
                  onTap: () {},
                ).animate(delay: 400.ms).fadeIn(),

                const SizedBox(height: 20),
                Text('PREFERÊNCIAS', style: AppTextStyles.goldLabel)
                    .animate(delay: 425.ms)
                    .fadeIn(),
                const SizedBox(height: 12),

                _OptionTile(
                  icon: Icons.history_rounded,
                  label: 'Histórico de agendamentos',
                  onTap: () {},
                ).animate(delay: 450.ms).fadeIn(),

                _OptionTile(
                  icon: Icons.star_outline_rounded,
                  label: 'Minhas avaliações',
                  onTap: () {},
                ).animate(delay: 475.ms).fadeIn(),

                _OptionTile(
                  icon: Icons.support_agent_rounded,
                  label: 'Suporte',
                  onTap: () {},
                ).animate(delay: 500.ms).fadeIn(),

                const SizedBox(height: 28),

                AppButton.outlined(
                  label: 'Sair',
                  icon: Icons.logout_rounded,
                  onPressed: () async {
                    await ref.read(authNotifierProvider.notifier).logout();
                    if (context.mounted) context.go(AppRoutes.login);
                  },
                ).animate(delay: 550.ms).fadeIn(),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppConstants.radiusCircle),
      ),
      child: Text(
        count,
        style: AppTextStyles.caption.copyWith(
          color: AppColors.onPrimary,
          fontWeight: FontWeight.w700,
        ),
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
            style: AppTextStyles.titleLarge
                .copyWith(color: AppColors.primary)),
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
  final Widget? trailing;

  const _OptionTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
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
        trailing: trailing ??
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textDisabled, size: 20),
        onTap: onTap,
      ),
    );
  }
}
