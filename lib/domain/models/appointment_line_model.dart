/// One service line inside a booking (same appointment may bundle several services).
///
/// Lines are executed **sequentially** in order: each line occupies a time slice
/// starting at [startOffsetMinutes] from the appointment [scheduledAt].
class AppointmentLineModel {
  final String id;
  final String serviceId;
  final String serviceName;
  final double price;
  final int durationMinutes;
  final String barberId;
  final String barberName;

  /// Minutes from the appointment start when this line begins.
  final int startOffsetMinutes;

  const AppointmentLineModel({
    required this.id,
    required this.serviceId,
    required this.serviceName,
    required this.price,
    required this.durationMinutes,
    required this.barberId,
    required this.barberName,
    this.startOffsetMinutes = 0,
  });

  DateTime startsAt(DateTime appointmentStart) =>
      appointmentStart.add(Duration(minutes: startOffsetMinutes));

  DateTime endsAt(DateTime appointmentStart) => startsAt(appointmentStart)
      .add(Duration(minutes: durationMinutes));

  AppointmentLineModel copyWith({
    String? id,
    String? serviceId,
    String? serviceName,
    double? price,
    int? durationMinutes,
    String? barberId,
    String? barberName,
    int? startOffsetMinutes,
  }) {
    return AppointmentLineModel(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      serviceName: serviceName ?? this.serviceName,
      price: price ?? this.price,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      barberId: barberId ?? this.barberId,
      barberName: barberName ?? this.barberName,
      startOffsetMinutes: startOffsetMinutes ?? this.startOffsetMinutes,
    );
  }
}

/// Draft line used before an [AppointmentModel] exists (booking wizard / API).
class AppointmentLineDraft {
  final String serviceId;
  final String barberId;

  const AppointmentLineDraft({
    required this.serviceId,
    required this.barberId,
  });
}
