import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../domain/providers/barber_provider.dart';
import '../../common/widgets/app_card.dart';

class AdminBarbersScreen extends ConsumerWidget {
  const AdminBarbersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final barbers = ref.watch(barbersProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Barbeiros', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded, color: AppColors.primary),
          ),
        ],
      ),
      body: barbers.when(
        data: (list) => ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) {
            final b = list[i];
            return AppCard(
              hasGoldBorder: i == 0,
              onTap: () {},
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: i == 0
                              ? AppColors.goldGradient
                              : null,
                          color: i != 0 ? AppColors.surfaceHighest : null,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            b.initials,
                            style: AppTextStyles.titleMedium.copyWith(
                              color: i == 0
                                  ? AppColors.onPrimary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(b.name,
                                    style: AppTextStyles.titleSmall),
                                if (i == 0) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary
                                          .withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'OWNER',
                                      style: AppTextStyles.caption.copyWith(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w800),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(b.specialty,
                                style: AppTextStyles.bodySmall),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star_rounded,
                                  color: AppColors.primary, size: 14),
                              const SizedBox(width: 3),
                              Text('${b.rating}',
                                  style: AppTextStyles.labelMedium
                                      .copyWith(color: AppColors.primary)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: b.isAvailable
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),
                  const Divider(color: AppColors.divider, thickness: 0.5),
                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _MiniStat(
                          label: 'Cortes', value: '${b.totalCuts}'),
                      _MiniStat(
                          label: 'Avaliações',
                          value: '${b.reviewCount}'),
                      _MiniStat(
                          label: 'Serviços',
                          value: '${b.serviceIds.length}'),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(
                                AppConstants.radiusCircle),
                            border: Border.all(
                                color:
                                    AppColors.primary.withValues(alpha: 0.3),
                                width: 0.5),
                          ),
                          child: Text(
                            'Gerenciar',
                            style: AppTextStyles.caption
                                .copyWith(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate(delay: (i * 80).ms).fadeIn().slideY(begin: 0.1);
          },
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(
              strokeWidth: 2, color: AppColors.primary),
        ),
        error: (_, __) => const SizedBox(),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;

  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.titleSmall
                .copyWith(color: AppColors.textPrimary)),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
