import '../../datasources/mock/mock_data.dart';
import '../../models/appointment_model.dart';
import '../interfaces/i_appointment_repository.dart';

class MockAppointmentRepository implements IAppointmentRepository {
  final List<AppointmentModel> _appointments = MockData.appointments;

  @override
  Future<List<AppointmentModel>> getAppointmentsByClient(
      String clientId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _appointments
        .where((a) => a.clientId == clientId)
        .toList()
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getAppointmentsByBarber(
      String barberId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _appointments
        .where((a) => a.barberId == barberId)
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getAllAppointments() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_appointments)
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getTodayAppointments() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final today = DateTime.now();
    return _appointments
        .where((a) =>
            a.scheduledAt.year == today.year &&
            a.scheduledAt.month == today.month &&
            a.scheduledAt.day == today.day)
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  @override
  Future<AppointmentModel> createAppointment(
      AppointmentModel appointment) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _appointments.add(appointment);
    return appointment;
  }

  @override
  Future<AppointmentModel> updateStatus(
      String id, AppointmentStatus status) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _appointments.indexWhere((a) => a.id == id);
    if (index == -1) throw Exception('Agendamento não encontrado');
    final updated = _appointments[index].copyWith(status: status);
    _appointments[index] = updated;
    return updated;
  }

  @override
  Future<void> cancelAppointment(String id) async {
    await updateStatus(id, AppointmentStatus.cancelled);
  }
}
