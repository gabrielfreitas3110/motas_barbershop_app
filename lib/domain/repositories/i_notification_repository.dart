import '../models/notification_item.dart';

abstract interface class INotificationRepository {
  Future<List<NotificationItem>> getNotificationsForUser(String userId);

  Future<NotificationItem> addNotification(NotificationItem item);

  Future<NotificationItem?> markAsRead(String id, String userId);

  Future<void> markAllRead(String userId);

  /// Creates synthetic reminder notifications for upcoming appointments (mock).
  Future<void> syncAppointmentReminders(String userId);
}
