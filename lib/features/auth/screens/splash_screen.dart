import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/app_logo_header.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    Future.delayed(AppConstants.splashDuration, () {
      if (mounted) context.go(AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: Stack(
        children: [
          // ── Decorative radial glow (top-right) ───────────────────────────
          Positioned(
            top: -100,
            right: -80,
            child: AnimatedBuilder(
              animation: _pulseCtrl,
              builder: (_, __) => Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(
                          alpha: 0.10 + _pulseCtrl.value * 0.04),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Decorative radial glow (bottom-left) ──────────────────────────
          Positioned(
            bottom: -80,
            left: -60,
            child: AnimatedBuilder(
              animation: _pulseCtrl,
              builder: (_, __) => Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(
                          alpha: 0.07 + _pulseCtrl.value * 0.03),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Fine grid ornament (upper area) ───────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 220,
            child: CustomPaint(
              painter: _GridPainter(),
            ),
          ),

          // ── Main content ──────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 3),

                // Logo mark
                const AppLogoHeader.large()
                    .animate()
                    .fadeIn(duration: 800.ms, curve: Curves.easeOut)
                    .scale(
                      begin: const Offset(0.75, 0.75),
                      end: const Offset(1.0, 1.0),
                      duration: 900.ms,
                      curve: Curves.easeOutBack,
                    ),

                const SizedBox(height: AppDimensions.spaceXxl),

                // Vintage-inspired separator
                _Ornament()
                    .animate(delay: 500.ms)
                    .fadeIn(duration: 600.ms),

                const Spacer(flex: 4),

                // Bottom brand line
                _BottomLine()
                    .animate(delay: 700.ms)
                    .fadeIn(duration: 600.ms),

                const SizedBox(height: AppDimensions.spaceXl),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Inner widgets ─────────────────────────────────────────────────────────

class _Ornament extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 40,
          height: 0.5,
          color: AppColors.primary.withValues(alpha: 0.45),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 3,
                height: 3,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'DESDE 2020',
                style: AppTextStyles.overline.copyWith(
                  color: AppColors.primary.withValues(alpha: 0.75),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 3,
                height: 3,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 0.5,
          color: AppColors.primary.withValues(alpha: 0.45),
        ),
      ],
    );
  }
}

class _BottomLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: AppColors.primary.withValues(alpha: 0.55),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Carregando...',
              style: AppTextStyles.caption,
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spaceSm),
        Text(
          AppConstants.appTagline.toUpperCase(),
          style: AppTextStyles.overline,
        ),
      ],
    );
  }
}

/// Subtle dot-grid ornament painted in the background.
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.04)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.fill;

    const spacing = 22.0;
    const dotSize = 1.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotSize, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
