import '../models/barber_model.dart';

abstract interface class IBarberRepository {
  Future<List<BarberModel>> getBarbers();

  Future<BarberModel> getBarberById(String id);

  Future<BarberModel> getBarberByUserId(String userId);

  /// Free `HH:mm` starts for [barberId] on [date] for a block of [durationMinutes].
  /// [serviceId] validates that the barber performs that service (optional).
  Future<List<String>> getAvailableSlots({
    required String barberId,
    required DateTime date,
    int durationMinutes = 45,
    String? serviceId,
  });
}
