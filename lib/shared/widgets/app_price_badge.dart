import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/formatters.dart';

// ═══════════════════════════════════════════════════════════════════════════
// AppPriceBadge — prominent price display with optional original price
// ═══════════════════════════════════════════════════════════════════════════
class AppPriceBadge extends StatelessWidget {
  final double price;
  final double? originalPrice;
  final bool large;
  final bool onDark;

  const AppPriceBadge({
    super.key,
    required this.price,
    this.originalPrice,
    this.large = false,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final hasDiscount =
        originalPrice != null && originalPrice! > price;

    if (large) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            AppFormatters.currency(price),
            style: AppTextStyles.price,
          ),
          if (hasDiscount)
            Text(
              AppFormatters.currency(originalPrice!),
              style: AppTextStyles.priceOriginal,
            ),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        if (hasDiscount) ...[
          Text(
            AppFormatters.currency(originalPrice!),
            style: AppTextStyles.priceOriginal,
          ),
          const SizedBox(width: 6),
        ],
        Text(
          AppFormatters.currency(price),
          style: AppTextStyles.priceSmall,
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// AppPromoTag — promotional badge (MAIS POPULAR, NOVO, etc.)
// ═══════════════════════════════════════════════════════════════════════════
class AppPromoTag extends StatelessWidget {
  final String label;
  final bool useGoldBg;

  const AppPromoTag(
    this.label, {
    super.key,
    this.useGoldBg = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spaceSm + 2,
          vertical: AppDimensions.spaceXs),
      decoration: BoxDecoration(
        gradient: useGoldBg ? AppColors.goldGradient : null,
        color: useGoldBg ? null : AppColors.surfaceHighest,
        borderRadius:
            BorderRadius.circular(AppDimensions.radiusFull),
        border: useGoldBg
            ? null
            : Border.all(
                color: AppColors.border, width: AppDimensions.borderThin),
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTextStyles.tagText.copyWith(
          color: useGoldBg
              ? AppColors.onPrimary
              : AppColors.textSecondary,
        ),
      ),
    );
  }
}
