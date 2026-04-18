import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/app_logo_header.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../../../shared/widgets/app_text_field.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'gabriel@email.com');
  final _passCtrl = TextEditingController(text: '123456');

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: Stack(
        children: [
          // ── Background decorations ────────────────────────────────────────
          Positioned(
            top: -60,
            right: -40,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.09),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: -80,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withValues(alpha: 0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // ── Scrollable content ────────────────────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenHorizontalPadding + 4,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: height * 0.07),

                    // Logo
                    const AppLogoHeader.medium()
                        .animate()
                        .fadeIn(duration: 700.ms)
                        .slideY(
                          begin: -0.15,
                          end: 0,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    SizedBox(height: height * 0.06),

                    // Divider label
                    const AppDividerLabel('Acesse sua conta')
                        .animate(delay: 200.ms)
                        .fadeIn(),

                    const SizedBox(height: AppDimensions.spaceXl),

                    // Email field
                    AppTextField.email(
                      controller: _emailCtrl,
                      label: 'E-mail',
                      validator: (v) => (v == null || v.isEmpty)
                          ? 'Informe o e-mail'
                          : null,
                    )
                        .animate(delay: 300.ms)
                        .fadeIn()
                        .slideX(begin: -0.08, end: 0),

                    const SizedBox(height: AppDimensions.spaceMd),

                    // Password field
                    AppTextField.password(
                      controller: _passCtrl,
                      validator: (v) => (v == null || v.isEmpty)
                          ? 'Informe a senha'
                          : null,
                    )
                        .animate(delay: 380.ms)
                        .fadeIn()
                        .slideX(begin: -0.08, end: 0),

                    const SizedBox(height: AppDimensions.spaceXs),

                    // Forgot password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 4),
                        ),
                        child: Text(
                          'Esqueci minha senha',
                          style: AppTextStyles.bodySmall
                              .copyWith(color: AppColors.primary),
                        ),
                      ),
                    ).animate(delay: 430.ms).fadeIn(),

                    const SizedBox(height: AppDimensions.spaceLg),

                    // CTA
                    AppPrimaryButton(
                      label: 'Entrar',
                      trailingIcon: Icons.arrow_forward_rounded,
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.go(AppRoutes.selectProfile);
                        }
                      },
                    )
                        .animate(delay: 500.ms)
                        .fadeIn()
                        .slideY(begin: 0.15, end: 0),

                    const SizedBox(height: AppDimensions.spaceXxl),

                    // Demo access card
                    _DemoCard()
                        .animate(delay: 650.ms)
                        .fadeIn(),

                    const SizedBox(height: AppDimensions.spaceXl),

                    // Version / footer
                    Text(
                      'v1.0.0  ·  Mota\'s Barbearia',
                      style: AppTextStyles.caption.copyWith(
                          color: AppColors.textDisabled
                              .withValues(alpha: 0.5)),
                    ).animate(delay: 700.ms).fadeIn(),

                    const SizedBox(height: AppDimensions.spaceXl),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(
            color: AppColors.border, width: AppDimensions.borderThin),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 3,
                height: 3,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(
                'ACESSO RÁPIDO (DEMO)',
                style: AppTextStyles.goldLabel.copyWith(fontSize: 10),
              ),
              const SizedBox(width: 8),
              Container(
                width: 3,
                height: 3,
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Na próxima tela escolha o perfil\nde acesso (Cliente, Barbeiro ou Admin).',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
