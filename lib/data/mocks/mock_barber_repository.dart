import '../../domain/models/appointment_line_model.dart';
import '../../domain/models/barber_model.dart';
import '../../domain/repositories/i_barber_repository.dart';
import 'mock_data_store.dart';
import 'mock_scheduling.dart';

class MockBarberRepository implements IBarberRepository {
  MockDataStore get _store => MockDataStore.instance;

  @override
  Future<List<BarberModel>> getBarbers() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<BarberModel>.from(_store.barbers);
  }

  @override
  Future<BarberModel> getBarberById(String id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _store.barbers.firstWhere(
      (b) => b.id == id,
      orElse: () => throw StateError('Barbeiro não encontrado'),
    );
  }

  @override
  Future<BarberModel> getBarberByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _store.barbers.firstWhere(
      (b) => b.userId == userId,
      orElse: () => throw StateError('Barbeiro não encontrado'),
    );
  }

  @override
  Future<List<String>> getAvailableSlots({
    required String barberId,
    required DateTime date,
    int durationMinutes = 45,
    String? serviceId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final barber = await getBarberById(barberId);
    final resolvedServiceId = _resolveServiceId(barber, durationMinutes, serviceId);

    return MockScheduling.availableStartTimes(
      day: date,
      drafts: [
        AppointmentLineDraft(
          serviceId: resolvedServiceId,
          barberId: barberId,
        ),
      ],
      appointments: _store.appointments,
      barbers: _store.barbers.toList(),
      serviceIdToName: _store.serviceNames,
      serviceIdToPrice: _store.servicePrices,
      serviceIdToDuration: _store.serviceDurations,
    );
  }

  String _resolveServiceId(
    BarberModel barber,
    int durationMinutes,
    String? hint,
  ) {
    if (hint != null && barber.serviceIds.contains(hint)) return hint;
    for (final id in barber.serviceIds) {
      if (_store.serviceDurations[id] == durationMinutes) return id;
    }
    return barber.serviceIds.first;
  }
}
