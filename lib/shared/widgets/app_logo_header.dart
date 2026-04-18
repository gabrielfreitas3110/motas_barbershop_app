import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';

/// Branding header — logo mark + name + optional tagline.
///
/// Sizes:
///   • `AppLogoHeader.large()`   → splash / onboarding (120px logo)
///   • `AppLogoHeader.medium()`  → auth screens (72px logo)
///   • `AppLogoHeader.small()`   → inside app bars (36px logo)
class AppLogoHeader extends StatelessWidget {
  final double logoSize;
  final bool showName;
  final bool showTagline;
  final bool horizontal;
  final bool animate;

  const AppLogoHeader({
    super.key,
    this.logoSize = 72,
    this.showName = true,
    this.showTagline = false,
    this.horizontal = false,
    this.animate = false,
  });

  const AppLogoHeader.large({super.key})
      : logoSize = 120,
        showName = true,
        showTagline = true,
        horizontal = false,
        animate = true;

  const AppLogoHeader.medium({super.key})
      : logoSize = 76,
        showName = true,
        showTagline = false,
        horizontal = false,
        animate = false;

  const AppLogoHeader.small({super.key})
      : logoSize = 36,
        showName = false,
        showTagline = false,
        horizontal = true,
        animate = false;

  @override
  Widget build(BuildContext context) {
    final mark = _LogoMark(size: logoSize, animate: animate);
    final nameWidget = _LogoName();
    final taglineWidget = _LogoTagline();

    if (horizontal) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          mark,
          if (showName) ...[
            const SizedBox(width: 10),
            nameWidget,
          ],
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        if (showName) ...[
          const SizedBox(height: 16),
          nameWidget,
        ],
        if (showTagline) ...[
          const SizedBox(height: 6),
          taglineWidget,
        ],
      ],
    );
  }
}

class _LogoMark extends StatelessWidget {
  final double size;
  final bool animate;
  const _LogoMark({required this.size, required this.animate});

  @override
  Widget build(BuildContext context) {
    // Replace inner content with Image.asset(AppConstants.logoPath) once logo is ready.
    Widget mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.goldGradient,
        boxShadow: AppColors.goldGlow,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Subtle inner ring
          Container(
            width: size * 0.82,
            height: size * 0.82,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.onPrimary.withValues(alpha: 0.15),
                width: 1,
              ),
            ),
          ),
          Text(
            'M',
            style: TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: size * 0.46,
              fontWeight: FontWeight.w700,
              color: AppColors.onPrimary,
              height: 1.0,
              letterSpacing: -1,
            ),
          ),
        ],
      ),
    );

    if (animate) {
      mark = mark
          .animate()
          .scale(
            begin: const Offset(0.6, 0.6),
            end: const Offset(1, 1),
            duration: 700.ms,
            curve: Curves.easeOutBack,
          )
          .fadeIn(duration: 500.ms);
    }

    return mark;
  }
}

class _LogoName extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text(
      AppConstants.appName.toUpperCase(),
      style: AppTextStyles.brand.copyWith(letterSpacing: 2.5),
      textAlign: TextAlign.center,
    );
  }
}

class _LogoTagline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 24,
          height: 0.5,
          color: AppColors.primary.withValues(alpha: 0.6),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.spaceSm),
          child: Text(
            AppConstants.appTagline.toUpperCase(),
            style: AppTextStyles.overline
                .copyWith(color: AppColors.primary.withValues(alpha: 0.8)),
          ),
        ),
        Container(
          width: 24,
          height: 0.5,
          color: AppColors.primary.withValues(alpha: 0.6),
        ),
      ],
    );
  }
}

// Keep AppLogo as a lightweight alias used by app bars.
class AppLogo extends StatelessWidget {
  final double size;
  final bool showTagline;
  final bool horizontal;

  const AppLogo({
    super.key,
    this.size = 72,
    this.showTagline = false,
    this.horizontal = false,
  });

  @override
  Widget build(BuildContext context) => AppLogoHeader(
        logoSize: size,
        showName: horizontal,
        showTagline: showTagline,
        horizontal: horizontal,
      );
}
