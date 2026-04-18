import 'appointment_line_model.dart';

enum AppointmentStatus {
  scheduled,
  confirmed,
  inProgress,
  completed,
  cancelled,
  noShow,
}

extension AppointmentStatusLabel on AppointmentStatus {
  String get label => switch (this) {
        AppointmentStatus.scheduled => 'Agendado',
        AppointmentStatus.confirmed => 'Confirmado',
        AppointmentStatus.inProgress => 'Em andamento',
        AppointmentStatus.completed => 'Concluído',
        AppointmentStatus.cancelled => 'Cancelado',
        AppointmentStatus.noShow => 'Não compareceu',
      };

  bool get isActive =>
      this == AppointmentStatus.scheduled ||
      this == AppointmentStatus.confirmed ||
      this == AppointmentStatus.inProgress;

  bool get isPast =>
      this == AppointmentStatus.completed ||
      this == AppointmentStatus.cancelled ||
      this == AppointmentStatus.noShow;
}

/// Aggregate booking: one client, one calendar block, one or more [lines]
/// (services may use the same or different barbers).
class AppointmentModel {
  final String id;
  final String clientId;
  final String clientName;
  final DateTime scheduledAt;
  final AppointmentStatus status;
  final String? notes;
  final DateTime createdAt;

  /// Ordered service lines (sequential execution).
  final List<AppointmentLineModel> lines;

  /// When the client rescheduled from a previous slot (mock audit).
  final DateTime? previousScheduledAt;

  const AppointmentModel({
    required this.id,
    required this.clientId,
    required this.clientName,
    required this.scheduledAt,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.lines,
    this.previousScheduledAt,
  }) : assert(lines.isNotEmpty);

  // ── Aggregates ───────────────────────────────────────────────────────────

  int get totalDurationMinutes =>
      lines.fold<int>(0, (s, e) => s + e.durationMinutes);

  double get totalPrice => lines.fold<double>(0, (s, e) => s + e.price);

  DateTime get endsAt =>
      scheduledAt.add(Duration(minutes: totalDurationMinutes));

  /// First line service id (legacy / quick filters).
  String get primaryServiceId => lines.first.serviceId;

  /// Human-readable services label.
  String get servicesLabel =>
      lines.map((e) => e.serviceName).join(' + ');

  /// Unique barber first names or full names for subtitle.
  String get barbersLabel {
    final names = <String>{};
    for (final l in lines) {
      names.add(l.barberName);
    }
    if (names.length == 1) return names.first;
    return names.map((n) => n.split(' ').first).join(' · ');
  }

  bool involvesBarber(String barberId) =>
      lines.any((l) => l.barberId == barberId);

  bool involvesService(String serviceId) =>
      lines.any((l) => l.serviceId == serviceId);

  bool get isToday {
    final now = DateTime.now();
    return scheduledAt.year == now.year &&
        scheduledAt.month == now.month &&
        scheduledAt.day == now.day;
  }

  bool get isUpcoming => scheduledAt.isAfter(DateTime.now());

  // ── Backward-compatible aliases (single-service UIs) ───────────────────────
  String get serviceId => primaryServiceId;
  String get serviceName => servicesLabel;
  double get servicePrice => totalPrice;
  int get serviceDurationMinutes => totalDurationMinutes;
  String get barberId => lines.first.barberId;
  String get barberName => barbersLabel;

  // ── Factory: single service / single barber ──────────────────────────────
  factory AppointmentModel.single({
    required String id,
    required String clientId,
    required String clientName,
    required String barberId,
    required String barberName,
    required String serviceId,
    required String serviceName,
    required double servicePrice,
    required int serviceDurationMinutes,
    required DateTime scheduledAt,
    required AppointmentStatus status,
    String? notes,
    required DateTime createdAt,
    DateTime? previousScheduledAt,
  }) {
    return AppointmentModel(
      id: id,
      clientId: clientId,
      clientName: clientName,
      scheduledAt: scheduledAt,
      status: status,
      notes: notes,
      createdAt: createdAt,
      previousScheduledAt: previousScheduledAt,
      lines: [
        AppointmentLineModel(
          id: '${id}_ln0',
          serviceId: serviceId,
          serviceName: serviceName,
          price: servicePrice,
          durationMinutes: serviceDurationMinutes,
          barberId: barberId,
          barberName: barberName,
          startOffsetMinutes: 0,
        ),
      ],
    );
  }

  AppointmentModel copyWith({
    String? id,
    String? clientId,
    String? clientName,
    DateTime? scheduledAt,
    AppointmentStatus? status,
    String? notes,
    DateTime? createdAt,
    List<AppointmentLineModel>? lines,
    DateTime? previousScheduledAt,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      lines: lines ?? this.lines,
      previousScheduledAt:
          previousScheduledAt ?? this.previousScheduledAt,
    );
  }
}
