import 'package:equatable/equatable.dart';

class AlertEntity extends Equatable {
  final String id;
  final String personName;
  final int personAge;
  final String description;
  final String lastSeenLocation;
  final double latitude;
  final double longitude;
  final String alertType;
  final String photoUrl;
  final String status;
  final String? resolution;
  final String createdById;
  final String createdByName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int? shares;
  final bool? isVerified;

  const AlertEntity({
    required this.id,
    required this.personName,
    required this.personAge,
    required this.description,
    required this.lastSeenLocation,
    required this.latitude,
    required this.longitude,
    required this.alertType,
    required this.photoUrl,
    required this.status,
    this.resolution,
    required this.createdById,
    required this.createdByName,
    required this.createdAt,
    required this.updatedAt,
    this.shares,
    this.isVerified,
  });

  bool get isActive => status == 'active';
  bool get isResolved => status == 'resolved';
  bool get isCancelled => status == 'cancelled';

  String get alertTypeDisplay {
    switch (alertType) {
      case 'child':
        return 'Enfant';
      case 'adult':
        return 'Adulte';
      case 'vehicle':
        return 'Véhicule';
      default:
        return 'Inconnu';
    }
  }

  String get alertTypeEmoji {
    switch (alertType) {
      case 'child':
        return '👶';
      case 'adult':
        return '👨';
      case 'vehicle':
        return '🚗';
      default:
        return '❓';
    }
  }

  String get statusDisplay {
    switch (status) {
      case 'active':
        return 'Active';
      case 'resolved':
        return 'Résolue';
      case 'cancelled':
        return 'Annulée';
      case 'investigating':
        return 'En cours d\'investigation';
      default:
        return 'Inconnu';
    }
  }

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
        personName,
        personAge,
        description,
        lastSeenLocation,
        latitude,
        longitude,
        alertType,
        photoUrl,
        status,
        resolution,
        createdById,
        createdByName,
        createdAt,
        updatedAt,
        shares,
        isVerified,
      ];
}