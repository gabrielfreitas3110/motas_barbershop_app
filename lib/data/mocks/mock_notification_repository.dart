import '../../domain/models/notification_item.dart';
import '../../domain/repositories/i_notification_repository.dart';
import 'mock_data_store.dart';

class MockNotificationRepository implements INotificationRepository {
  MockDataStore get _store => MockDataStore.instance;

  List<NotificationItem> get _items => _store.notifications;

  @override
  Future<List<NotificationItem>> getNotificationsForUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 220));
    await syncAppointmentReminders(userId);
    return _items
        .where((n) => n.userId == userId)
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<NotificationItem> addNotification(NotificationItem item) async {
    await Future.delayed(const Duration(milliseconds: 150));
    _items.insert(0, item);
    return item;
  }

  @override
  Future<NotificationItem?> markAsRead(String id, String userId) async {
    await Future.delayed(const Duration(milliseconds: 120));
    final i = _items.indexWhere((n) => n.id == id && n.userId == userId);
    if (i == -1) return null;
    final u = _items[i].copyWith(isRead: true);
    _items[i] = u;
    return u;
  }

  @override
  Future<void> markAllRead(String userId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    for (var i = 0; i < _items.length; i++) {
      if (_items[i].userId == userId && !_items[i].isRead) {
        _items[i] = _items[i].copyWith(isRead: true);
      }
    }
  }

  @override
  Future<void> syncAppointmentReminders(String userId) async {
    final now = DateTime.now();
    final horizon = now.add(const Duration(hours: 24));

    final upcoming = _store.appointments.where((a) {
      if (a.clientId != userId) return false;
      if (!a.status.isActive) return false;
      return a.scheduledAt.isAfter(now) && a.scheduledAt.isBefore(horizon);
    });

    for (final a in upcoming) {
      final key = 'rem_${a.id}';
      if (_items.any((n) => n.id == key)) continue;

      await addNotification(
        NotificationItem(
          id: key,
          userId: userId,
          title: 'Lembrete de agendamento',
          body:
              'Seu horário (${a.servicesLabel}) às ${_hm(a.scheduledAt)} com ${a.barbersLabel} está chegando.',
          type: NotificationType.appointmentReminder,
          isRead: false,
          createdAt: now,
          actionRoute: '/client/appointments',
        ),
      );
    }
  }

  String _hm(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}
