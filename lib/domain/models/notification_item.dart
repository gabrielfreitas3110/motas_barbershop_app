enum NotificationType {
  appointmentReminder,
  appointmentConfirmed,
  appointmentCancelled,
  promotion,
  system,
}

extension NotificationTypeLabel on NotificationType {
  String get label => switch (this) {
        NotificationType.appointmentReminder => 'Lembrete',
        NotificationType.appointmentConfirmed => 'Confirmado',
        NotificationType.appointmentCancelled => 'Cancelado',
        NotificationType.promotion => 'Promoção',
        NotificationType.system => 'Sistema',
      };
}

class NotificationItem {
  final String id;
  final String userId;
  final String title;
  final String body;
  final NotificationType type;
  final bool isRead;
  final DateTime createdAt;
  final String? actionRoute;

  const NotificationItem({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    this.isRead = false,
    required this.createdAt,
    this.actionRoute,
  });

  NotificationItem copyWith({
    String? id,
    String? userId,
    String? title,
    String? body,
    NotificationType? type,
    bool? isRead,
    DateTime? createdAt,
    String? actionRoute,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      actionRoute: actionRoute ?? this.actionRoute,
    );
  }
}
