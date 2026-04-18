import '../../domain/models/appointment_model.dart';
import '../../domain/models/appointment_line_model.dart';
import '../../domain/models/barber_model.dart';

/// Pure scheduling helpers for mock repositories (replace with API rules later).
abstract final class MockScheduling {
  static const int slotStepMinutes = 15;

  static const Map<int, String> _weekdayPt = {
    1: 'Segunda',
    2: 'Terça',
    3: 'Quarta',
    4: 'Quinta',
    5: 'Sexta',
    6: 'Sábado',
    7: 'Domingo',
  };

  static String weekdayNamePt(DateTime d) => _weekdayPt[d.weekday]!;

  static bool barberWorksOn(BarberModel barber, DateTime day) {
    return barber.workingDays.contains(weekdayNamePt(day));
  }

  static ({int h, int m}) parseHm(String hm) {
    final p = hm.split(':');
    return (h: int.parse(p[0]), m: int.parse(p[1]));
  }

  /// Busy intervals for [barberId] on the same calendar day as [day].
  /// Only **scheduled / confirmed / inProgress** appointments block the agenda.
  static List<({DateTime start, DateTime end})> busyIntervalsForBarber({
    required String barberId,
    required DateTime day,
    required List<AppointmentModel> appointments,
    String? excludeAppointmentId,
  }) {
    final ranges = <({DateTime start, DateTime end})>[];
    for (final a in appointments) {
      if (a.id == excludeAppointmentId) continue;
      if (a.status == AppointmentStatus.completed ||
          a.status == AppointmentStatus.cancelled ||
          a.status == AppointmentStatus.noShow) {
        continue;
      }
      for (final line in a.lines) {
        if (line.barberId != barberId) continue;
        final start = line.startsAt(a.scheduledAt);
        final end = line.endsAt(a.scheduledAt);
        if (!_sameCalendarDay(start, day)) continue;
        ranges.add((start: start, end: end));
      }
    }
    return ranges;
  }

  static bool _sameCalendarDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool hasOverlap(
    DateTime start,
    DateTime end,
    List<({DateTime start, DateTime end})> busy,
  ) {
    for (final b in busy) {
      if (start.isBefore(b.end) && b.start.isBefore(end)) return true;
    }
    return false;
  }

  /// Validates a sequential multi-line booking against all barbers involved.
  static bool canPlaceBooking({
    required DateTime appointmentStart,
    required List<AppointmentLineModel> lines,
    required List<AppointmentModel> allAppointments,
    String? excludeAppointmentId,
  }) {
    for (final line in lines) {
      final s = line.startsAt(appointmentStart);
      final e = line.endsAt(appointmentStart);
      final busy = busyIntervalsForBarber(
        barberId: line.barberId,
        day: appointmentStart,
        appointments: allAppointments,
        excludeAppointmentId: excludeAppointmentId,
      );
      if (hasOverlap(s, e, busy)) return false;
    }
    return true;
  }

  static List<AppointmentLineModel> buildLinesFromDrafts({
    required String appointmentId,
    required List<AppointmentLineDraft> drafts,
    required Map<String, String> serviceIdToName,
    required Map<String, double> serviceIdToPrice,
    required Map<String, int> serviceIdToDuration,
    required Map<String, String> barberIdToName,
  }) {
    var offset = 0;
    final out = <AppointmentLineModel>[];
    for (var i = 0; i < drafts.length; i++) {
      final d = drafts[i];
      final dur = serviceIdToDuration[d.serviceId]!;
      out.add(AppointmentLineModel(
        id: '${appointmentId}_ln$i',
        serviceId: d.serviceId,
        serviceName: serviceIdToName[d.serviceId]!,
        price: serviceIdToPrice[d.serviceId]!,
        durationMinutes: dur,
        barberId: d.barberId,
        barberName: barberIdToName[d.barberId]!,
        startOffsetMinutes: offset,
      ));
      offset += dur;
    }
    return out;
  }

  /// Start times (`HH:mm`) on [day] where the full sequential booking fits.
  static List<String> availableStartTimes({
    required DateTime day,
    required List<AppointmentLineDraft> drafts,
    required List<AppointmentModel> appointments,
    required List<BarberModel> barbers,
    required Map<String, String> serviceIdToName,
    required Map<String, double> serviceIdToPrice,
    required Map<String, int> serviceIdToDuration,
    String? excludeAppointmentId,
  }) {
    if (drafts.isEmpty) return [];

    final totalMinutes =
        drafts.fold<int>(0, (s, d) => s + serviceIdToDuration[d.serviceId]!);

    for (final d in drafts) {
      final b = barbers.firstWhere((x) => x.id == d.barberId,
          orElse: () => throw ArgumentError('Unknown barber ${d.barberId}'));
      if (!barberWorksOn(b, day)) return [];
    }

    var openM = 0;
    var closeM = 24 * 60;
    for (final d in drafts) {
      final b = barbers.firstWhere((x) => x.id == d.barberId);
      final o = parseHm(b.workingHoursStart);
      final c = parseHm(b.workingHoursEnd);
      openM = _max(openM, o.h * 60 + o.m);
      closeM = _min(closeM, c.h * 60 + c.m);
    }
    if (openM + totalMinutes > closeM) return [];

    final barberNames = {for (final bb in barbers) bb.id: bb.name};
    final out = <String>[];

    for (var t = openM; t + totalMinutes <= closeM; t += slotStepMinutes) {
      final start = DateTime(day.year, day.month, day.day, t ~/ 60, t % 60);
      final lines = buildLinesFromDrafts(
        appointmentId: 'tmp',
        drafts: drafts,
        serviceIdToName: serviceIdToName,
        serviceIdToPrice: serviceIdToPrice,
        serviceIdToDuration: serviceIdToDuration,
        barberIdToName: barberNames,
      );
      if (canPlaceBooking(
        appointmentStart: start,
        lines: lines,
        allAppointments: appointments,
        excludeAppointmentId: excludeAppointmentId,
      )) {
        out.add(_formatHm(t ~/ 60, t % 60));
      }
    }
    return out;
  }
}

int _max(int a, int b) => a > b ? a : b;
int _min(int a, int b) => a < b ? a : b;

String _formatHm(int h, int m) =>
    '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
