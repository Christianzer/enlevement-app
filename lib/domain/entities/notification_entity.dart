import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final String id;
  final String title;
  final String message;
  final String type;
  final bool isRead;
  final String? actionUrl;
  final Map<String, dynamic>? data;
  final DateTime createdAt;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    this.actionUrl,
    this.data,
    required this.createdAt,
  });

  String get typeDisplay {
    switch (type) {
      case 'alert_created':
        return 'Nouvelle alerte';
      case 'alert_resolved':
        return 'Alerte résolue';
      case 'alert_nearby':
        return 'Alerte à proximité';
      case 'system':
        return 'Système';
      case 'moderation':
        return 'Modération';
      case 'emergency':
        return 'Urgence';
      default:
        return 'Notification';
    }
  }

  String get typeEmoji {
    switch (type) {
      case 'alert_created':
        return '🚨';
      case 'alert_resolved':
        return '✅';
      case 'alert_nearby':
        return '📍';
      case 'system':
        return 'ℹ️';
      case 'moderation':
        return '⚖️';
      case 'emergency':
        return '🆘';
      default:
        return '🔔';
    }
  }

  bool get isEmergency => type == 'emergency';
  bool get isAlert => type.startsWith('alert_');

  Duration get timeSinceCreated => DateTime.now().difference(createdAt);

  String get timeAgo {
    final duration = timeSinceCreated;
    if (duration.inMinutes < 1) {
      return 'À l\'instant';
    } else if (duration.inHours < 1) {
      return 'Il y a ${duration.inMinutes}min';
    } else if (duration.inDays < 1) {
      return 'Il y a ${duration.inHours}h';
    } else {
      return 'Il y a ${duration.inDays}j';
    }
  }

  @override
  List<Object?> get props => [
        id,
        title,
        message,
        type,
        isRead,
        actionUrl,
        data,
        createdAt,
      ];
}