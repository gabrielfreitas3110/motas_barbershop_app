import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/appointment_model.dart';
import '../models/user_model.dart';
import '../repositories/i_appointment_repository.dart';
import '../../data/mocks/mock_appointment_repository.dart';
import 'auth_provider.dart';
import 'barber_provider.dart';

final appointmentRepositoryProvider = Provider<IAppointmentRepository>(
  (_) => MockAppointmentRepository(),
);

final clientAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];
  return ref.read(appointmentRepositoryProvider).getAppointmentsByClient(user.id);
});

final upcomingClientAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  final all = await ref.watch(clientAppointmentsProvider.future);
  return all.where((a) => a.status.isActive && a.isUpcoming).toList();
});

final pastClientAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  final all = await ref.watch(clientAppointmentsProvider.future);
  return all.where((a) => a.status.isPast).toList();
});

final nextAppointmentProvider =
    FutureProvider.autoDispose<AppointmentModel?>((ref) async {
  final upcoming = await ref.watch(upcomingClientAppointmentsProvider.future);
  if (upcoming.isEmpty) return null;
  return (upcoming..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt))).first;
});

final barberAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user?.role == UserRole.barber) {
    final barber = await ref
        .read(barberRepositoryProvider)
        .getBarberByUserId(user!.id);
    return ref
        .read(appointmentRepositoryProvider)
        .getAppointmentsByBarber(barber.id);
  }
  return ref
      .read(appointmentRepositoryProvider)
      .getAppointmentsByBarber('brb_01');
});

final todayBarberAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  final all = await ref.watch(barberAppointmentsProvider.future);
  final today = DateTime.now();
  return all
      .where((a) =>
          a.scheduledAt.year == today.year &&
          a.scheduledAt.month == today.month &&
          a.scheduledAt.day == today.day)
      .toList();
});

final allAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  return ref.read(appointmentRepositoryProvider).getAllAppointments();
});

final todayAllAppointmentsProvider =
    FutureProvider.autoDispose<List<AppointmentModel>>((ref) async {
  return ref.read(appointmentRepositoryProvider).getTodayAppointments();
});

// ── Booking wizard state ───────────────────────────────────────────────────
class BookingState {
  final String? selectedServiceId;
  final String? selectedBarberId;
  final DateTime? selectedDate;
  final String? selectedSlot;

  const BookingState({
    this.selectedServiceId,
    this.selectedBarberId,
    this.selectedDate,
    this.selectedSlot,
  });

  bool get isComplete =>
      selectedServiceId != null &&
      selectedBarberId != null &&
      selectedDate != null &&
      selectedSlot != null;

  BookingState copyWith({
    String? selectedServiceId,
    String? selectedBarberId,
    DateTime? selectedDate,
    String? selectedSlot,
  }) {
    return BookingState(
      selectedServiceId: selectedServiceId ?? this.selectedServiceId,
      selectedBarberId: selectedBarberId ?? this.selectedBarberId,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedSlot: selectedSlot ?? this.selectedSlot,
    );
  }
}

class BookingNotifier extends Notifier<BookingState> {
  @override
  BookingState build() => const BookingState();

  void selectService(String id) =>
      state = state.copyWith(selectedServiceId: id);
  void selectBarber(String id) =>
      state = state.copyWith(selectedBarberId: id);
  void selectDate(DateTime date) =>
      state = state.copyWith(selectedDate: date);
  void selectSlot(String slot) =>
      state = state.copyWith(selectedSlot: slot);
  void reset() => state = const BookingState();
}

final bookingProvider =
    NotifierProvider<BookingNotifier, BookingState>(BookingNotifier.new);
