import '../../models/barber_model.dart';

abstract interface class IBarberRepository {
  Future<List<BarberModel>> getBarbers();
  Future<BarberModel> getBarberById(String id);
  Future<BarberModel> getBarberByUserId(String userId);
  Future<List<String>> getAvailableSlots(
      {required String barberId, required DateTime date});
}
