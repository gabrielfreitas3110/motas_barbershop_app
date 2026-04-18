import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/barber_model.dart';
import '../repositories/i_barber_repository.dart';
import '../../data/mocks/mock_barber_repository.dart';

final barberRepositoryProvider = Provider<IBarberRepository>(
  (_) => MockBarberRepository(),
);

final barbersProvider =
    FutureProvider.autoDispose<List<BarberModel>>((ref) async {
  return ref.read(barberRepositoryProvider).getBarbers();
});

final availableBarbersProvider =
    FutureProvider.autoDispose<List<BarberModel>>((ref) async {
  final all = await ref.watch(barbersProvider.future);
  return all.where((b) => b.isAvailable).toList();
});

final barberByIdProvider =
    FutureProvider.autoDispose.family<BarberModel, String>((ref, id) async {
  return ref.read(barberRepositoryProvider).getBarberById(id);
});

final availableSlotsProvider = FutureProvider.autoDispose
    .family<
        List<String>,
        ({
          String barberId,
          DateTime date,
          int durationMinutes,
          String? serviceId,
        })>((ref, params) async {
  return ref.read(barberRepositoryProvider).getAvailableSlots(
        barberId: params.barberId,
        date: params.date,
        durationMinutes: params.durationMinutes,
        serviceId: params.serviceId,
      );
});
