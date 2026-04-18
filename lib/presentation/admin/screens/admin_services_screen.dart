import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/providers/service_provider.dart';
import '../../common/widgets/app_card.dart';

class AdminServicesScreen extends ConsumerWidget {
  const AdminServicesScreen({super.key});

  static const _iconMap = {
    'cut': Icons.content_cut_rounded,
    'spa': Icons.spa_rounded,
    'face': Icons.face_rounded,
    'star': Icons.star_rounded,
    'brush': Icons.brush_rounded,
    'water_drop': Icons.water_drop_rounded,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final services = ref.watch(servicesProvider);

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: AppBar(
        title: Text('Serviços', style: AppTextStyles.titleLarge),
        backgroundColor: AppColors.scaffold,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded, color: AppColors.primary),
          ),
        ],
      ),
      body: services.when(
        data: (list) => ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: list.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) {
            final svc = list[i];
            return AppCard(
              onTap: () => _showEditDialog(context, ref, svc),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMd),
                      border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          width: 0.5),
                    ),
                    child: Icon(
                      _iconMap[svc.iconName] ?? Icons.spa_rounded,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(svc.name, style: AppTextStyles.titleSmall),
                        const SizedBox(height: 3),
                        Text(
                          AppFormatters.duration(svc.durationMinutes),
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        AppFormatters.currency(svc.price),
                        style: AppTextStyles.price,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: svc.isActive
                              ? AppColors.success
                              : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate(delay: (i * 70).ms).fadeIn().slideY(begin: 0.1);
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

  void _showEditDialog(BuildContext context, WidgetRef ref, dynamic service) {
    final priceCtrl =
        TextEditingController(text: service.price.toStringAsFixed(0));

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 32,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Editar: ${service.name}',
                    style: AppTextStyles.titleMedium),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              style: AppTextStyles.bodyLarge,
              decoration: const InputDecoration(
                labelText: 'Preço (R\$)',
                prefixIcon: Icon(Icons.attach_money_rounded),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${service.name} atualizado para R\$ ${priceCtrl.text}'),
                      backgroundColor: AppColors.surfaceHighest,
                    ),
                  );
                },
                child: const Text('Salvar alterações'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
