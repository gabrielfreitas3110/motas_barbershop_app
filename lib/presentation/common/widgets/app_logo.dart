import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';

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
  Widget build(BuildContext context) {
    final logoWidget = _buildLogoImage();
    final nameWidget = _buildName();

    if (horizontal) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          logoWidget,
          const SizedBox(width: 12),
          nameWidget,
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        logoWidget,
        if (showTagline) ...[
          const SizedBox(height: 12),
          nameWidget,
          const SizedBox(height: 4),
          Text(
            AppConstants.appTagline.toUpperCase(),
            style: AppTextStyles.goldLabel,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }

  Widget _buildLogoImage() {
    // Shows a premium placeholder until assets/images/logo.png is added
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.goldGradient,
        boxShadow: AppColors.goldGlow,
      ),
      child: Center(
        child: Text(
          'M',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontSize: size * 0.5,
            fontWeight: FontWeight.w700,
            color: AppColors.onPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildName() {
    return Text(
      AppConstants.appName,
      style: AppTextStyles.displaySmall.copyWith(
        color: AppColors.textPrimary,
        letterSpacing: 1.5,
      ),
      textAlign: TextAlign.center,
    );
  }
}
