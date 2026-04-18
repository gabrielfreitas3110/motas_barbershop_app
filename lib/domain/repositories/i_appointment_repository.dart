import '../models/appointment_model.dart';
import '../models/appointment_line_model.dart';

abstract interface class IAppointmentRepository {
  Future<List<AppointmentModel>> getAppointmentsByClient(String clientId);

  Future<List<AppointmentModel>> getAppointmentsByBarber(String barberId);

  Future<List<AppointmentModel>> getAllAppointments();

  Future<List<AppointmentModel>> getTodayAppointments();

  /// Completed + cancelled (past) — visit history for profile / "histórico".
  Future<List<AppointmentModel>> getClientVisitHistory(String clientId);

  Future<AppointmentModel> createAppointment(AppointmentModel appointment);

  /// Validates overlap + shop hours, then persists.
  Future<AppointmentModel> createBookingFromDrafts({
    required String clientId,
    required String clientName,
    required DateTime scheduledAt,
    required List<AppointmentLineDraft> drafts,
  });

  Future<AppointmentModel> updateStatus(String id, AppointmentStatus status);

  Future<void> cancelAppointment(String id);

  /// Moves booking to [newScheduledAt] (same duration / lines), validates overlap.
  Future<AppointmentModel> rescheduleAppointment(String id, DateTime newScheduledAt);

  /// Free start times (`HH:mm`) for [date] given sequential [drafts] and total duration.
  Future<List<String>> getAvailableSlotsForDrafts({
    required DateTime date,
    required List<AppointmentLineDraft> drafts,
    String? excludeAppointmentId,
  });
}
