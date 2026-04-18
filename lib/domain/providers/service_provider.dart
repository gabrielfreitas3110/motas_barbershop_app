import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/service_model.dart';
import '../repositories/i_service_repository.dart';
import '../../data/mocks/mock_service_repository.dart';

final serviceRepositoryProvider = Provider<IServiceRepository>(
  (_) => MockServiceRepository(),
);

final servicesProvider =
    FutureProvider.autoDispose<List<ServiceModel>>((ref) async {
  return ref.read(serviceRepositoryProvider).getServices();
});

final activeServicesProvider =
    FutureProvider.autoDispose<List<ServiceModel>>((ref) async {
  final all = await ref.watch(servicesProvider.future);
  return all.where((s) => s.isActive).toList();
});

final serviceByIdProvider =
    FutureProvider.autoDispose.family<ServiceModel, String>((ref, id) async {
  return ref.read(serviceRepositoryProvider).getServiceById(id);
});
