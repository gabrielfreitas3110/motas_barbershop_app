import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/notification_item.dart';
import '../repositories/i_notification_repository.dart';
import '../../data/mocks/mock_notification_repository.dart';

final notificationRepositoryProvider = Provider<INotificationRepository>(
  (_) => MockNotificationRepository(),
);

final userNotificationsProvider =
    FutureProvider.autoDispose.family<List<NotificationItem>, String>(
  (ref, userId) async {
    return ref.read(notificationRepositoryProvider).getNotificationsForUser(userId);
  },
);
