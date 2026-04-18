import '../../datasources/mock/mock_data.dart';
import '../../models/barber_model.dart';
import '../interfaces/i_barber_repository.dart';

class MockBarberRepository implements IBarberRepository {
  final List<BarberModel> _barbers = MockData.barbers;

  @override
  Future<List<BarberModel>> getBarbers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_barbers);
  }

  @override
  Future<BarberModel> getBarberById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _barbers.firstWhere(
      (b) => b.id == id,
      orElse: () => throw Exception('Barbeiro não encontrado'),
    );
  }

  @override
  Future<BarberModel> getBarberByUserId(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _barbers.firstWhere(
      (b) => b.userId == userId,
      orElse: () => throw Exception('Barbeiro não encontrado'),
    );
  }

  @override
  Future<List<String>> getAvailableSlots({
    required String barberId,
    required DateTime date,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final all = List<String>.from(MockData.availableSlots);
    all.removeWhere((s) => MockData.bookedSlots.contains(s));
    return all;
  }
}
