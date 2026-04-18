import '../../models/appointment_model.dart';

abstract interface class IAppointmentRepository {
  Future<List<AppointmentModel>> getAppointmentsByClient(String clientId);
  Future<List<AppointmentModel>> getAppointmentsByBarber(String barberId);
  Future<List<AppointmentModel>> getAllAppointments();
  Future<List<AppointmentModel>> getTodayAppointments();
  Future<AppointmentModel> createAppointment(AppointmentModel appointment);
  Future<AppointmentModel> updateStatus(
      String id, AppointmentStatus status);
  Future<void> cancelAppointment(String id);
}
