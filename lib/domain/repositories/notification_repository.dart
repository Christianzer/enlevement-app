import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<List<NotificationEntity>> getNotifications({
    int page = 1,
    int limit = 20,
  });
  
  Future<int> getUnreadCount();
  
  Future<void> markAsRead(String id);
  
  Future<void> markAllAsRead();
  
  Future<void> deleteNotification(String id);
  
  Stream<List<NotificationEntity>> watchNotifications();
  
  Stream<int> watchUnreadCount();
  
  Future<void> requestPermission();
  
  Future<String?> getFcmToken();
  
  Future<void> subscribeToTopic(String topic);
  
  Future<void> unsubscribeFromTopic(String topic);
}