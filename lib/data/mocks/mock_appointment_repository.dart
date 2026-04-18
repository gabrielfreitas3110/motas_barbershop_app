import '../../domain/models/appointment_model.dart';
import '../../domain/models/appointment_line_model.dart';
import '../../domain/repositories/i_appointment_repository.dart';
import 'mock_data_store.dart';
import 'mock_scheduling.dart';

class MockAppointmentRepository implements IAppointmentRepository {
  MockDataStore get _store => MockDataStore.instance;

  List<AppointmentModel> get _list => _store.appointments;

  @override
  Future<List<AppointmentModel>> getAppointmentsByClient(String clientId) async {
    await Future.delayed(const Duration(milliseconds: 350));
    return _list
        .where((a) => a.clientId == clientId)
        .toList()
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getAppointmentsByBarber(String barberId) async {
    await Future.delayed(const Duration(milliseconds: 350));
    return _list
        .where((a) => a.involvesBarber(barberId))
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getAllAppointments() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List<AppointmentModel>.from(_list)
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getTodayAppointments() async {
    await Future.delayed(const Duration(milliseconds: 250));
    final today = DateTime.now();
    return _list
        .where((a) => a.isToday)
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  @override
  Future<List<AppointmentModel>> getClientVisitHistory(String clientId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();
    return _list
        .where((a) =>
            a.clientId == clientId &&
            (a.status == AppointmentStatus.completed ||
                (a.status == AppointmentStatus.cancelled &&
                    a.scheduledAt.isBefore(now))))
        .toList()
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
  }

  @override
  Future<AppointmentModel> createAppointment(AppointmentModel appointment) async {
    await Future.delayed(const Duration(milliseconds: 450));
    if (!MockScheduling.canPlaceBooking(
      appointmentStart: appointment.scheduledAt,
      lines: appointment.lines,
      allAppointments: _list,
    )) {
      throw StateError(
          'Conflito de agenda: um dos profissionais já possui horário neste período.');
    }
    _list.add(appointment);
    return appointment;
  }

  @override
  Future<AppointmentModel> createBookingFromDrafts({
    required String clientId,
    required String clientName,
    required DateTime scheduledAt,
    required List<AppointmentLineDraft> drafts,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (drafts.isEmpty) {
      throw ArgumentError('É necessário ao menos um serviço.');
    }

    for (final d in drafts) {
      final barber = _store.barbers.firstWhere((b) => b.id == d.barberId,
          orElse: () => throw ArgumentError('Barbeiro inválido.'));
      if (!barber.serviceIds.contains(d.serviceId)) {
        throw StateError(
            'O profissional ${barber.name} não realiza o serviço selecionado.');
      }
    }

    final id = _store.nextId('apt');
    final lines = MockScheduling.buildLinesFromDrafts(
      appointmentId: id,
      drafts: drafts,
      serviceIdToName: _store.serviceNames,
      serviceIdToPrice: _store.servicePrices,
      serviceIdToDuration: _store.serviceDurations,
      barberIdToName: {for (final b in _store.barbers) b.id: b.name},
    );

    if (!MockScheduling.canPlaceBooking(
      appointmentStart: scheduledAt,
      lines: lines,
      allAppointments: _list,
    )) {
      throw StateError(
          'Horário indisponível: conflito com outro agendamento da equipe.');
    }

    final appt = AppointmentModel(
      id: id,
      clientId: clientId,
      clientName: clientName,
      scheduledAt: scheduledAt,
      status: AppointmentStatus.scheduled,
      notes: null,
      createdAt: DateTime.now(),
      lines: lines,
    );
    _list.add(appt);
    return appt;
  }

  @override
  Future<AppointmentModel> updateStatus(
      String id, AppointmentStatus status) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final i = _list.indexWhere((a) => a.id == id);
    if (i == -1) throw StateError('Agendamento não encontrado.');
    final updated = _list[i].copyWith(status: status);
    _list[i] = updated;
    return updated;
  }

  @override
  Future<void> cancelAppointment(String id) async {
    await updateStatus(id, AppointmentStatus.cancelled);
  }

  @override
  Future<AppointmentModel> rescheduleAppointment(
      String id, DateTime newScheduledAt) async {
    await Future.delayed(const Duration(milliseconds: 450));
    final i = _list.indexWhere((a) => a.id == id);
    if (i == -1) throw StateError('Agendamento não encontrado.');
    final old = _list[i];
    if (old.status == AppointmentStatus.cancelled ||
        old.status == AppointmentStatus.completed) {
      throw StateError('Não é possível reagendar este agendamento.');
    }

    if (!MockScheduling.canPlaceBooking(
      appointmentStart: newScheduledAt,
      lines: old.lines,
      allAppointments: _list,
      excludeAppointmentId: id,
    )) {
      throw StateError('Novo horário indisponível por conflito na agenda.');
    }

    final updated = old.copyWith(
      scheduledAt: newScheduledAt,
      previousScheduledAt: old.scheduledAt,
    );
    _list[i] = updated;
    return updated;
  }

  @override
  Future<List<String>> getAvailableSlotsForDrafts({
    required DateTime date,
    required List<AppointmentLineDraft> drafts,
    String? excludeAppointmentId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 280));
    if (drafts.isEmpty) return [];
    return MockScheduling.availableStartTimes(
      day: date,
      drafts: drafts,
      appointments: _list,
      barbers: _store.barbers.toList(),
      serviceIdToName: _store.serviceNames,
      serviceIdToPrice: _store.servicePrices,
      serviceIdToDuration: _store.serviceDurations,
      excludeAppointmentId: excludeAppointmentId,
    );
  }
}
