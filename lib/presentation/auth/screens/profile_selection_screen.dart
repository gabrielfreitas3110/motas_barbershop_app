import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../data/models/user_model.dart';
import '../../../domain/providers/auth_provider.dart';
import '../../common/widgets/app_logo.dart';

class ProfileSelectionScreen extends ConsumerStatefulWidget {
  const ProfileSelectionScreen({super.key});

  @override
  ConsumerState<ProfileSelectionScreen> createState() =>
      _ProfileSelectionScreenState();
}

class _ProfileSelectionScreenState
    extends ConsumerState<ProfileSelectionScreen> {
  UserRole? _selecting;

  Future<void> _select(UserRole role) async {
    setState(() => _selecting = role);
    await ref.read(authNotifierProvider.notifier).loginWithProfile(role);

    if (!mounted) return;

    final route = switch (role) {
      UserRole.client => AppRoutes.clientHome,
      UserRole.barber => AppRoutes.barberHome,
      UserRole.admin => AppRoutes.adminDashboard,
    };
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),

              // ── Header ──────────────────────────────────────────────────
              const AppLogo(size: 64)
                  .animate()
                  .fadeIn(duration: 500.ms),

              const SizedBox(height: 24),

              Text(
                'Como deseja entrar?',
                style: AppTextStyles.displaySmall,
                textAlign: TextAlign.center,
              ).animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),

              const SizedBox(height: 8),

              Text(
                'Selecione seu perfil de acesso',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ).animate(delay: 150.ms).fadeIn(),

              const SizedBox(height: 48),

              // ── Profile cards ───────────────────────────────────────────
              Expanded(
                child: Column(
                  children: [
                    _ProfileCard(
                      role: UserRole.client,
                      title: 'Cliente',
                      subtitle: 'Agende serviços, veja seu histórico\ne gerencie seus agendamentos.',
                      icon: Icons.person_rounded,
                      isLoading: _selecting == UserRole.client,
                      onTap: () => _select(UserRole.client),
                    ).animate(delay: 200.ms).fadeIn().slideX(begin: -0.15, end: 0),

                    const SizedBox(height: 16),

                    _ProfileCard(
                      role: UserRole.barber,
                      title: 'Barbeiro',
                      subtitle: 'Visualize sua agenda, clientes\ne acompanhe seus ganhos.',
                      icon: Icons.content_cut_rounded,
                      isLoading: _selecting == UserRole.barber,
                      onTap: () => _select(UserRole.barber),
                    ).animate(delay: 300.ms).fadeIn().slideX(begin: 0.15, end: 0),

                    const SizedBox(height: 16),

                    _ProfileCard(
                      role: UserRole.admin,
                      title: 'Administrador',
                      subtitle: 'Dashboard completo, gestão de\nbarbeiros, serviços e relatórios.',
                      icon: Icons.admin_panel_settings_rounded,
                      isLoading: _selecting == UserRole.admin,
                      onTap: () => _select(UserRole.admin),
                    ).animate(delay: 400.ms).fadeIn().slideX(begin: -0.15, end: 0),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final UserRole role;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isLoading;
  final VoidCallback onTap;

  const _ProfileCard({
    required this.role,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAdmin = role == UserRole.admin;

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: AppConstants.animFast,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isAdmin
              ? AppColors.cardGradient
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A1A1A), Color(0xFF141414)],
                ),
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          border: Border.all(
            color: isAdmin
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.border,
            width: isAdmin ? 1.0 : 0.5,
          ),
          boxShadow: isAdmin ? AppColors.cardShadow : null,
        ),
        child: Row(
          children: [
            // Icon container
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isAdmin ? AppColors.goldGradient : null,
                color: isAdmin ? null : AppColors.surfaceElevated,
                border: isAdmin
                    ? null
                    : Border.all(color: AppColors.border, width: 0.5),
              ),
              child: Icon(
                icon,
                color: isAdmin ? AppColors.onPrimary : AppColors.primary,
                size: 24,
              ),
            ),

            const SizedBox(width: 16),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // Arrow / loading
            if (isLoading)
              SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              )
            else
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppColors.primary,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }
}
