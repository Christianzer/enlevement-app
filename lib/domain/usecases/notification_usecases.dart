import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class GetNotificationsUseCase {
  final NotificationRepository _repository;

  GetNotificationsUseCase(this._repository);

  Future<List<NotificationEntity>> call({
    int page = 1,
    int limit = 20,
  }) async {
    if (page <= 0) {
      throw Exception('Le numéro de page doit être positif');
    }
    
    if (limit <= 0 || limit > 100) {
      throw Exception('La limite doit être entre 1 et 100');
    }

    return await _repository.getNotifications(page: page, limit: limit);
  }

  Stream<List<NotificationEntity>> watch() {
    return _repository.watchNotifications();
  }
}

class GetUnreadCountUseCase {
  final NotificationRepository _repository;

  GetUnreadCountUseCase(this._repository);

  Future<int> call() async {
    return await _repository.getUnreadCount();
  }

  Stream<int> watch() {
    return _repository.watchUnreadCount();
  }
}

class MarkNotificationAsReadUseCase {
  final NotificationRepository _repository;

  MarkNotificationAsReadUseCase(this._repository);

  Future<void> call(String id) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de notification requis');
    }

    await _repository.markAsRead(id);
  }
}

class MarkAllNotificationsAsReadUseCase {
  final NotificationRepository _repository;

  MarkAllNotificationsAsReadUseCase(this._repository);

  Future<void> call() async {
    await _repository.markAllAsRead();
  }
}

class DeleteNotificationUseCase {
  final NotificationRepository _repository;

  DeleteNotificationUseCase(this._repository);

  Future<void> call(String id) async {
    if (id.trim().isEmpty) {
      throw Exception('ID de notification requis');
    }

    await _repository.deleteNotification(id);
  }
}

class SetupNotificationsUseCase {
  final NotificationRepository _repository;

  SetupNotificationsUseCase(this._repository);

  Future<void> call() async {
    await _repository.requestPermission();
  }

  Future<String?> getFcmToken() async {
    return await _repository.getFcmToken();
  }

  Future<void> subscribeToAlerts() async {
    await _repository.subscribeToTopic('alerts');
  }

  Future<void> subscribeToEmergency() async {
    await _repository.subscribeToTopic('emergency');
  }

  Future<void> unsubscribeFromAlerts() async {
    await _repository.unsubscribeFromTopic('alerts');
  }

  Future<void> unsubscribeFromEmergency() async {
    await _repository.unsubscribeFromTopic('emergency');
  }
}

class NotificationPermissionUseCase {
  final NotificationRepository _repository;

  NotificationPermissionUseCase(this._repository);

  Future<void> requestPermission() async {
    await _repository.requestPermission();
  }
}